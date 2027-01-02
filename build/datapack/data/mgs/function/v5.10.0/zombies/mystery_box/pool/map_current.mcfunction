
#> mgs:v5.10.0/zombies/mystery_box/pool/map_current
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/pool/edit_map with storage mgs:zombies game
#
# @args		map_id (unknown)
#

$data modify storage mgs:temp _mb_map set from storage mgs:maps zombies[{id:"$(map_id)"}]

