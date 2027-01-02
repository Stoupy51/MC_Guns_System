
#> mgs:v5.10.0/maps/editor/map/duplicate
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/on_selected with storage mgs:temp map_menu
#
# @args		mode (unknown)
#			idx (unknown)
#

$data modify storage mgs:temp _new_map.map set from storage mgs:maps $(mode)[$(idx)]
$data modify storage mgs:temp _new_map.mode set value "$(mode)"
data modify storage mgs:temp _new_map.id set from storage mgs:temp _new_map.map.id
function mgs:v5.10.0/maps/editor/copy_name with storage mgs:temp _new_map.map
function mgs:v5.10.0/maps/editor/add with storage mgs:temp _new_map

