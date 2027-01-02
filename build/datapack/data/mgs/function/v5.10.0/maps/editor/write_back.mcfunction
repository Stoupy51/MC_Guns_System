
#> mgs:v5.10.0/maps/editor/write_back
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/do_save with storage mgs:temp map_edit
#
# @args		mode (unknown)
#			idx (unknown)
#

$data modify storage mgs:maps $(mode)[$(idx)] set from storage mgs:temp map_edit.map
scoreboard players add #maps_revision mgs.data 1

