
#> mgs:v5.9.1/maps/editor/copy_name
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/maps/editor/map/duplicate with storage mgs:temp _new_map.map
#
# @args		name (unknown)
#

$data modify storage mgs:temp _new_map.map.name set value "$(name) (copy)"

