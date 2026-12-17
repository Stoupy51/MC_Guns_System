
#> mgs:v5.4.5/dialog/close_then
#
# @within	mgs:v5.4.5/dialog/close_then
#			string in mgs:v5.4.5/zombies/save/load_row_add {run:\"zombies/save/load {slot:$(slot)}\"}
#			dialog mgs:v5.4.5/config
#			dialog mgs:v5.4.5/zombies/setup
#			dialog mgs:v5.4.5/multiplayer/setup
#			dialog mgs:v5.4.5/missions/setup
#
# @args		run (string)
#

dialog clear @s
$function mgs:v5.4.5/$(run)

