""" Ending a game and the ranked end-of-match stats. """
# Imports
from stewbeet import Mem, write_versioned_function

from ...helpers import MGS_TAG
from ...helpers.lifecycle import GameLifecycle
from ...helpers.ranked import RankedStat, ranking_lines
from ..gamemodes.base import team_score_text
from ..gamemodes.bomb.sites import BombSites
from ..gamemodes.dispatch import gm_dispatch
from ..kill_cam.shared import END_WAIT
from ..xp import WINNER_TAG


# Functions
def write_multiplayer_stop() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	BombSites.write_block_restore()

	## A line ends with the match XP, including the win or loss bonus that multiplayer/xp/on_game_end (in the on_game_end tag) adds first.
	ranking: str = ranking_lines("multiplayer/announce_stats", "mp", (
		RankedStat(objective="mp.kills", title="Kills", color="green"),
		RankedStat(objective="mp.deaths", title="Deaths", color="red"),
		RankedStat(objective="mp.xp_session", title="XP", color="gold", sign="+"),
	))
	game_over: str = '"\\n  ⚔  ",{"text":"GAME OVER","color":"gold","bold":true}'

	## Run by every win path once it has announced. A win path can run inside the kill signal, halfway through the victim's simulate_death,
	## so multiplayer/end waits for the next game_tick: the deciding kill pays its XP and its victim is reset with everyone else.
	write_versioned_function("multiplayer/request_end", f"""
scoreboard players operation #mp_end_tick {ns}.data = #total_tick {ns}.data

# Inside a kill, the death logged next is the final kill (see kill_cam/on_death).
execute if entity @a[tag={ns}.temp_victim] run scoreboard players set #kc_final {ns}.data 1
""")

	## Run by game_tick once an end is requested: the kill cam when a player kill ended the match, then stop.
	write_versioned_function("multiplayer/end", f"""
# A match with a kill cam waits first, with game_tick returning here every tick.
execute if score #kc_window {ns}.data matches 1 unless score #kc_wait {ns}.data matches 0.. run scoreboard players set #kc_wait {ns}.data {END_WAIT}
execute if score #kc_wait {ns}.data matches {END_WAIT} run effect give @a[scores={{{ns}.mp.in_game=1}}] minecraft:resistance 4 4 true
execute if score #kc_wait {ns}.data matches 1.. run return run scoreboard players remove #kc_wait {ns}.data 1

data modify storage {ns}:multiplayer game.state set value "ended"
execute unless function {ns}:v{version}/multiplayer/kill_cam/start run function {ns}:v{version}/multiplayer/stop
""")

	write_versioned_function("multiplayer/stop", f"""
{GameLifecycle.game_stop_guard(ns, "multiplayer")}

# A match already paid and on its end screen: STOP skips the rest of the hold.
execute if data storage {ns}:multiplayer game{{state:"ended"}} if score #mp_end_tick {ns}.data matches 0 run return run function {ns}:v{version}/multiplayer/release

function {ns}:v{version}/multiplayer/kill_cam/cleanup

# Stopped while it prepares, a match pays and shows nothing.
execute store success score #mp_played {ns}.data unless data storage {ns}:multiplayer game{{state:"preparing"}}

# Map scripts only run during a match, so the leave script comes before the lobby state.
execute as @a[scores={{{ns}.mp.in_game=1}}] run function {ns}:v{version}/shared/maps/call_script_at_base {{mode:"multiplayer",script:"leave"}}

# A match that ended by itself holds its players 15 s on the stats, unless another datapack hosts it, and only the release opens the lobby.
scoreboard players set #mp_hold {ns}.data 0
execute unless score #mp_hosted {ns}.data matches 1 if data storage {ns}:multiplayer game{{state:"ended"}} run scoreboard players set #mp_hold {ns}.data 1
execute if score #mp_hold {ns}.data matches 0 run data modify storage {ns}:multiplayer game.state set value "lobby"
scoreboard players set #mp_end_tick {ns}.data 0
schedule clear {ns}:v{version}/multiplayer/end_prep

{gm_dispatch(ns, version, "cleanup")}
# Whatever the mode: the setup dialog can change it during a match.
function {ns}:v{version}/multiplayer/gamemodes/bomb/restore_blocks
kill @e[tag={ns}.multiplayer_entity]
function {ns}:v{version}/shared/release_chunks {{mode:"multiplayer"}}

# Every listener of the signal reads the winners, which an FFA match marks by itself. A draw has none.
execute if score #mp_played {ns}.data matches 1 if score #red {ns}.mp.team > #blue {ns}.mp.team run tag @a[scores={{{ns}.mp.in_game=1,{ns}.mp.team=1}}] add {ns}.{WINNER_TAG}
execute if score #mp_played {ns}.data matches 1 if score #blue {ns}.mp.team > #red {ns}.mp.team run tag @a[scores={{{ns}.mp.in_game=1,{ns}.mp.team=2}}] add {ns}.{WINNER_TAG}
function #{ns}:multiplayer/on_game_end
tag @a remove {ns}.{WINNER_TAG}

{GameLifecycle.regen_disable_lines(ns, f"@a[scores={{{ns}.mp.in_game=1}}]")}

# The names keep their team's color until reset_player below.
execute if score #mp_played {ns}.data matches 1 run function {ns}:v{version}/multiplayer/announce_stats
execute if score #mp_played {ns}.data matches 0 run tellraw @a[scores={{{ns}.mp.in_game=1..}}] [{MGS_TAG},{{"text":"Match cancelled.","color":"red"}}]

scoreboard objectives setdisplay sidebar.team.red
scoreboard objectives setdisplay sidebar.team.blue
scoreboard objectives setdisplay sidebar.team.gold
scoreboard objectives remove {ns}.sidebar
scoreboard objectives setdisplay list

execute if score #mp_hold {ns}.data matches 1 run return run schedule function {ns}:v{version}/multiplayer/release 300t
function {ns}:v{version}/multiplayer/release
""")

	# Team scores mean nothing in FFA.
	write_versioned_function("multiplayer/announce_stats", f"""
execute if data storage {ns}:multiplayer game{{gamemode:"ffa"}} run tellraw @a[scores={{{ns}.mp.in_game=1..}}] ["",{game_over}]
execute unless data storage {ns}:multiplayer game{{gamemode:"ffa"}} run tellraw @a[scores={{{ns}.mp.in_game=1..}}] ["",{game_over},"     ",{team_score_text()}]
{ranking}
""")

	write_versioned_function("multiplayer/release", f"""
schedule clear {ns}:v{version}/multiplayer/release
data modify storage {ns}:multiplayer game.state set value "lobby"
execute as @a[scores={{{ns}.mp.in_game=1}}] run function {ns}:v{version}/multiplayer/reset_player
scoreboard players set #mp_has_boundary {ns}.data 0
scoreboard players set #mp_hosted {ns}.data 0
""")

	## Run as each match player by release, at login for one who was away then, and when one leaves a match under way.
	write_versioned_function("multiplayer/reset_player", f"""
attribute @s minecraft:movement_speed base reset
attribute @s minecraft:jump_strength base reset
attribute @s minecraft:waypoint_receive_range base reset
attribute @s minecraft:waypoint_transmit_range base reset
effect clear @s darkness
effect clear @s blindness
effect clear @s night_vision
gamemode adventure @s[gamemode=spectator]

# The deciding kill's victim still shows its respawn countdown.
title @s clear

team leave @s
function {ns}:v{version}/lobby/return
scoreboard players set @s {ns}.mp.team 0
scoreboard players set @s {ns}.mp.spectate_timer 0
scoreboard players set @s {ns}.mp.in_game 0
tag @s remove {ns}.give_class_menu
tag @s remove {ns}.kc_viewer

# Search & Destroy and Demolition: whoever leaves with the bomb drops it (see snd/recover_bomb).
tag @s remove {ns}.snd_carrier
tag @s remove {ns}.snd_alive
tag @s remove {ns}.demo_atk
""")
	write_versioned_function("stats/login", f"""
# Back during a later match than the one they left.
execute if entity @s[tag={ns}.give_class_menu,scores={{{ns}.mp.in_game=1}}] unless score @s {ns}.mp.match = #mp_match {ns}.data run function {ns}:v{version}/multiplayer/reset_player
{GameLifecycle.login_lines(ns, "multiplayer", "mp")}
""")

