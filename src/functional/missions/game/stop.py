""" Ending a mission and late joining one. """
# Imports
from stewbeet import Mem, write_versioned_function

from ...helpers import MGS_TAG
from ...helpers.lifecycle import GameLifecycle


# Functions
def write_missions_stop() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_versioned_function("missions/stop", f"""
{GameLifecycle.game_stop_guard(ns, "missions")}
execute unless data storage {ns}:missions game{{state:"ended"}} run tellraw @a[scores={{{ns}.mi.in_game=1}}] [{MGS_TAG},{{"text":"Mission ended.","color":"red"}}]
data modify storage {ns}:missions game.state set value "lobby"
schedule clear {ns}:v{version}/missions/end_prep
schedule clear {ns}:v{version}/missions/stop

kill @e[tag={ns}.mission_enemy]
kill @e[tag={ns}.missions_entity]

execute if score #mi_has_boundary {ns}.data matches 1 run function {ns}:v{version}/shared/remove_forceload
execute if data storage {ns}:missions game.kept_chunks[0] run function {ns}:v{version}/missions/release_chunks

function #{ns}:missions/on_mission_end

{GameLifecycle.regen_disable_lines(ns, f"@a[scores={{{ns}.mi.in_game=1}}]")}

execute as @a[scores={{{ns}.mi.in_game=1}}] run function {ns}:v{version}/missions/reset_player
scoreboard players set @a {ns}.mi.in_game 0
scoreboard players set #mi_timer {ns}.data 0
scoreboard players set #mi_total_enemies {ns}.data 0
scoreboard players set #mi_has_boundary {ns}.data 0
scoreboard players set @a {ns}.mi.kills 0
scoreboard players set @a {ns}.mi.deaths 0
""")

	## Run as a player of the mission: at stop, when they go back to the lobby, and at login for one who was away when it ended.
	write_versioned_function("missions/reset_player", f"""
attribute @s minecraft:movement_speed base reset
attribute @s minecraft:jump_strength base reset
effect clear @s darkness
effect clear @s blindness
effect clear @s night_vision
gamemode adventure @s[gamemode=spectator]
clear @s compass[custom_data~{{{ns}:{{compass:true}}}}]
function {ns}:v{version}/shared/maps/call_script_at_base {{mode:"missions",script:"leave"}}
team leave @s
function {ns}:v{version}/lobby/return
scoreboard players set @s {ns}.mp.team 0
scoreboard players set @s {ns}.mi.in_game 0
tag @s remove {ns}.give_class_menu
""")
	write_versioned_function("stats/login", GameLifecycle.login_lines(ns, "missions", "mi"))

	## Late joiners.
	write_versioned_function("missions/join_game", GameLifecycle.late_join_flow_lines(
		ns,
		"missions",
		f"{ns}.mi.in_game",
		"No active mission to join!",
		"You are already in the mission!",
		f"""
scoreboard players set @s {ns}.mi.in_game 1
scoreboard players set @s {ns}.mp.team 1
team join {ns}.missions @s
scoreboard players set @s {ns}.mi.kills 0
scoreboard players operation @s {ns}.mi.kill_base = @s {ns}.mi.kill_total
scoreboard players set @s {ns}.mi.deaths 0
scoreboard players set @s {ns}.mp.xp_session 0
scoreboard players set @s {ns}.mp.death_count 0
scoreboard players set @s {ns}.mp.spectate_timer 0
""",
		f"{ns}:v{version}/missions/respawn_tp",
		"joined the mission!",
		"green",
		post_class_lines=f"item replace entity @s hotbar.3 with compass[custom_data={{{ns}:{{compass:true}}}}]",
	))

