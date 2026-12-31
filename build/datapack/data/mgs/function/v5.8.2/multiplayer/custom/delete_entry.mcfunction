
#> mgs:v5.8.2/multiplayer/custom/delete_entry
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/multiplayer/custom/delete with storage mgs:temp _target
#
# @args		id (unknown)
#

$data remove storage mgs:multiplayer custom_loadouts[{id:$(id)}]

