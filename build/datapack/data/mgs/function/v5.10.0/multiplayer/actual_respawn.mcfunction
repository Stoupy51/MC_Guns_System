
#> mgs:v5.10.0/multiplayer/actual_respawn
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/game_tick [ at @s ]
#

execute unless score #in_multiplayer_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"multiplayer",fn:"mgs:v5.10.0/multiplayer/actual_respawn"}

function mgs:v5.10.0/multiplayer/respawn_tp

# The stamina system owns the hunger bar.
scoreboard players set @s mgs.stam_seen 0

function mgs:v5.10.0/multiplayer/apply_class

gamemode adventure @s

execute if data storage mgs:multiplayer game.map.respawn_commands[0] at @s run function mgs:v5.10.0/shared/run_respawn_commands {mode:"multiplayer"}

# Run as the respawning player.
function mgs:v5.10.0/shared/maps/call_script_at_base {mode:"multiplayer",script:"respawn"}

