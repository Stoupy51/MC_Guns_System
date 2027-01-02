
#> mgs:v5.10.0/zombies/doors/store_name
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/doors/setup_iter with storage mgs:temp _door_name
#
# @args		id (unknown)
#

$data modify storage mgs:zombies door_names."$(id)".name set from storage mgs:temp _door_name.name
$data modify storage mgs:zombies door_names."$(id)".back_name set from storage mgs:temp _door_name.back_name

