
#> mgs:v5.10.0/multiplayer/custom/set_public
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/toggle_visibility with storage mgs:temp _target
#
# @args		id (unknown)
#

$execute store result storage mgs:multiplayer custom_loadouts[{id:$(id)}].public byte 1 run scoreboard players get #pub mgs.data

