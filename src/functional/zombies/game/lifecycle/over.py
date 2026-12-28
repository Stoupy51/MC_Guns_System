""" Game over, stopping a game and the operator-only fast restart. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....helpers import MGS_TAG
from ....helpers.dialogs import Dialogs
from ....helpers.lifecycle import GameLifecycle
from ....helpers.ranked import RankedStat, ranking_lines
from ....helpers.titles import TitleTimes
from ....progression import Xp


# Functions
def write_zombies_over() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	ranking: str = ranking_lines("zombies/announce_stats", "zb", (
		RankedStat(objective="zb.kills", title="Kills", color="green"),
		RankedStat(objective="zb.downs", title="Downs", color="red"),
		RankedStat(objective="zb.points", title="Points", color="gold"),
	), side="zb")

	write_versioned_function("zombies/game_over", f"""
data modify storage {ns}:zombies game.state set value "ended"

# The roster snapshot lets a fast restart work after the auto-stop clears in_game 15 s later (see zombies/restart).
tag @a remove {ns}.zb_last_roster
tag @a[scores={{{ns}.zb.in_game=1}}] add {ns}.zb_last_roster

# Their bodies stay on the floor until the stop, but nobody will revive them.
scoreboard players add @a[scores={{{ns}.zb.in_game=1,{ns}.zb.downed=1}}] {ns}.st.zb.deaths 1

{TitleTimes.BANNER.cmd(f'@a[scores={{{ns}.zb.in_game=1..}}]')}
execute store result score #final_round {ns}.data run data get storage {ns}:zombies game.round
title @a[scores={{{ns}.zb.in_game=1..}}] subtitle [{{"text":"Round ","color":"gray"}},{{"score":{{"name":"#final_round","objective":"{ns}.data"}},"color":"white","bold":true}}]
title @a[scores={{{ns}.zb.in_game=1..}}] title {{"text":"GAME OVER","color":"red","bold":true}}
title @a[scores={{{ns}.zb.in_game=1..}}] actionbar ""

# Paid here so the line below can show the amount.
function {ns}:v{version}/zombies/xp/on_game_over
tellraw @a[scores={{{ns}.zb.in_game=1..}}] ["","\\n  🧟  ",{{"text":"GAME OVER","color":"red","bold":true}},"     ",{{"text":"Round ","color":"gray"}},{{"score":{{"name":"#final_round","objective":"{ns}.data"}},"color":"white","bold":true}},"   ",{Xp.suffix("zb", "game_over")}]
{ranking}

function #{ns}:zombies/on_game_end

stopsound @a[scores={{{ns}.zb.in_game=1..}}]
execute as @a[scores={{{ns}.zb.in_game=1..}}] at @s run playsound {ns}:zombies/game_over ambient @s ~ ~ ~ 0.3 1.0

# suggest_command only runs at permission level 2, so the restart is operator-only.
tellraw @a[scores={{{ns}.zb.in_game=1..}}] ["",{MGS_TAG}," ",{Dialogs.btn("⟲ Fast Restart", f"/function {ns}:v{version}/zombies/restart", "green", "Restart with the same map, variant and players (operators only)")}]

schedule function {ns}:v{version}/zombies/stop 300t
""")

	write_versioned_function("zombies/stop", f"""
{GameLifecycle.game_stop_guard(ns, "zombies")}
execute unless data storage {ns}:zombies game{{state:"ended"}} run tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{{"text":"Zombies game ended.","color":"red"}}]
data modify storage {ns}:zombies game.state set value "lobby"
schedule clear {ns}:v{version}/zombies/end_prep
schedule clear {ns}:v{version}/zombies/stop
scoreboard players set #zb_next_round {ns}.data 0
scoreboard players set #zb_to_spawn {ns}.data 0

# The attribute and NoAI restore of reset_player is part of the normal cleanup.
scoreboard players set #zb_freeze {ns}.data 0
scoreboard players set #zb_resume_timer {ns}.data 0
tag @e[tag={ns}.zb_frozen_ai] remove {ns}.zb_frozen_ai
# Gone at their next tick: killed, they would be saved with the chunks released below in the middle of their death, a pose the game cannot write.
execute as @e[type=minecraft:mannequin,tag={ns}.downed_mannequin] run data merge entity @s {{Health:0f,DeathTime:19s}}
kill @e[tag={ns}.zombie_round]
kill @e[tag={ns}.zombies_entity]

function {ns}:v{version}/shared/release_chunks {{mode:"zombies"}}

scoreboard objectives setdisplay sidebar.team.yellow
scoreboard objectives remove {ns}.zb_sidebar
function {ns}:v{version}/zombies/restore_time with storage {ns}:zombies game
time resume

{GameLifecycle.regen_disable_lines(ns, f"@a[scores={{{ns}.zb.in_game=1}}]")}

execute as @a[scores={{{ns}.zb.in_game=1}}] run function {ns}:v{version}/zombies/reset_player
""")

	write_versioned_function("zombies/restore_time", "$time set $(world_time)")

	## Run as a roster player, at stop or when they come back after their run ended. Feature files append their own lines.
	write_versioned_function("zombies/reset_player", f"""
attribute @s minecraft:max_health base reset
attribute @s minecraft:movement_speed base reset
attribute @s minecraft:jump_strength base reset
attribute @s minecraft:entity_interaction_range base reset
effect clear @s
gamemode adventure @s[gamemode=spectator]
function {ns}:v{version}/shared/maps/call_script_at_base {{mode:"zombies",script:"leave"}}
team leave @s
function {ns}:v{version}/lobby/return

scoreboard players set @s {ns}.zb.in_game 0
scoreboard players set @s {ns}.zb.run 0
scoreboard players set @s {ns}.zb.tactical_type 0
# The XP spend tracker is reset too, or the reset reads as points spent (see xp).
scoreboard players set @s {ns}.zb.points 0
scoreboard players set @s {ns}.zb.xp_pts_prev 0
scoreboard players set @s {ns}.zb.xp_spent_acc 0
scoreboard players set @s {ns}.zb.kills 0
scoreboard players set @s {ns}.zb.downs 0
scoreboard players set @s {ns}.zb.passive 0
scoreboard players set @s {ns}.zb.ability 0
scoreboard players set @s {ns}.zb.ability_cd 0
scoreboard players set @s {ns}.zb.prev_kills 0
scoreboard players set @s {ns}.mp.spectate_timer 0
tag @s remove {ns}.give_class_menu
""")

	## A roster player back online. zb.run tells a player of the current run from one whose run ended while they were away.
	write_versioned_function("zombies/on_rejoin", f"""
scoreboard players set @s {ns}.zb.rejoins 0
execute unless score @s {ns}.zb.run matches 1.. run return 0

execute unless score @s {ns}.zb.run = #zb_run {ns}.data run return run function {ns}:v{version}/zombies/clear_stale_player
execute if data storage {ns}:zombies game{{state:"lobby"}} run return run function {ns}:v{version}/zombies/clear_stale_player
execute if data storage {ns}:zombies game{{state:"active"}} run function {ns}:v{version}/zombies/rejoin
""")

	write_versioned_function("zombies/clear_stale_player", f"""
function {ns}:v{version}/zombies/reset_player
tellraw @s [{MGS_TAG},{{"text":"The zombies game you were in ended while you were away.","color":"gray"}}]
""")

	# Fast restart with the same map, variant and roster. Only reachable through /function, so operator-only.
	write_versioned_function("zombies/restart", f"""
# Roster: players still in game, else the snapshot game_over took. Tagged so it survives the stop below.
execute if entity @a[scores={{{ns}.zb.in_game=1}}] run tag @a[scores={{{ns}.zb.in_game=1}}] add {ns}.zb_restart
execute unless entity @a[scores={{{ns}.zb.in_game=1}}] run tag @a[tag={ns}.zb_last_roster] add {ns}.zb_restart
execute unless entity @a[tag={ns}.zb_restart] run return run tellraw @s [{MGS_TAG},{{"text":"Nothing to restart: no players from the last game.","color":"red"}}]

# Before tearing anything down.
execute if data storage {ns}:zombies game{{map_id:""}} run return run function {ns}:v{version}/zombies/restart_no_map

# Already stopped once the end screen is over. stop keeps game.map_id and the variant.
execute unless data storage {ns}:zombies game{{state:"lobby"}} run function {ns}:v{version}/zombies/stop
scoreboard players set @a[tag={ns}.zb_restart] {ns}.zb.in_game 1
tag @a[tag={ns}.zb_restart] remove {ns}.zb_restart
tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{{"text":"An operator restarted the game.","color":"yellow"}}]
function {ns}:v{version}/zombies/start
""")

	## Warns and drops the roster tag.
	write_versioned_function("zombies/restart_no_map", f"""
tag @a[tag={ns}.zb_restart] remove {ns}.zb_restart
tellraw @s [{MGS_TAG},{{"text":"No map selected. Open the setup menu first.","color":"red"}}]
""")

