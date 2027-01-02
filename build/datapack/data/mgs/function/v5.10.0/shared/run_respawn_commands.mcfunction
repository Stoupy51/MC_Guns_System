
#> mgs:v5.10.0/shared/run_respawn_commands
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/actual_respawn {mode:"multiplayer"} [ at @s ]
#			mgs:v5.10.0/missions/actual_respawn {mode:"missions"} [ at @s ]
#
# @args		mode (string)
#

$data modify storage mgs:temp _respawn_cmd_iter set from storage mgs:$(mode) game.map.respawn_commands
execute if data storage mgs:temp _respawn_cmd_iter[0] at @s run function mgs:v5.10.0/shared/run_respawn_commands_iter

