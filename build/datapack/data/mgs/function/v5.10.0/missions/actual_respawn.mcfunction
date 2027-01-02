
#> mgs:v5.10.0/missions/actual_respawn
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/game_tick [ at @s ]
#

execute unless score #in_missions_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"missions",fn:"mgs:v5.10.0/missions/actual_respawn"}

gamemode adventure @s

function mgs:v5.10.0/missions/respawn_tp
scoreboard players set @s mgs.mi.died_here 0

# The stamina system owns the hunger bar.
scoreboard players set @s mgs.stam_seen 0

# Lost on death.
function mgs:v5.10.0/multiplayer/apply_class

item replace entity @s hotbar.3 with compass[custom_data={mgs:{compass:true}}]

execute if data storage mgs:missions game.map.respawn_commands[0] at @s run function mgs:v5.10.0/shared/run_respawn_commands {mode:"missions"}

# Run as the respawning player.
function mgs:v5.10.0/shared/maps/call_script_at_base {mode:"missions",script:"respawn"}

