
#> mgs:v5.5.0/dialog/close_then
#
# @within	mgs:v5.5.0/dialog/close_then
#			string in mgs:v5.5.0/zombies/show_setup {run:\"zombies/start\"}
#			string in mgs:v5.5.0/zombies/show_setup {run:\"zombies/stop\"}
#			string in mgs:v5.5.0/zombies/show_setup {run:\"zombies/restart\"}
#			string in mgs:v5.5.0/zombies/show_setup {run:\"zombies/join_game\"}
#			string in mgs:v5.5.0/zombies/save/load_row_add {run:\"zombies/save/load {slot:$(slot)}\"}
#			string in mgs:v5.5.0/multiplayer/show_setup {run:\"multiplayer/join_game\"}
#			string in mgs:v5.5.0/multiplayer/show_setup {run:\"multiplayer/start\"}
#			string in mgs:v5.5.0/multiplayer/show_setup {run:\"multiplayer/stop\"}
#			string in mgs:v5.5.0/missions/show_setup {run:\"missions/start\"}
#			string in mgs:v5.5.0/missions/show_setup {run:\"missions/stop\"}
#			string in mgs:v5.5.0/missions/show_setup {run:\"missions/join_game\"}
#			dialog mgs:v5.5.0/config
#			dialog mgs:v5.5.0/zombies/setup/running
#			dialog mgs:v5.5.0/multiplayer/setup/running
#			dialog mgs:v5.5.0/missions/setup/running
#
# @args		run (string)
#

dialog clear @s
$function mgs:v5.5.0/$(run)

