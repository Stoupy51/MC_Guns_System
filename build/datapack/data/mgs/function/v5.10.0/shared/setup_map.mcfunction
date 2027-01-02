
#> mgs:v5.10.0/shared/setup_map
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/setup with storage mgs:temp _setup
#			mgs:v5.10.0/multiplayer/setup with storage mgs:temp _setup
#			mgs:v5.10.0/missions/setup with storage mgs:temp _setup
#
# @args		mode (string)
#			map_id (unknown)
#

$execute if data storage mgs:maps $(mode)[{id:"$(map_id)"}] run data modify storage mgs:temp _setup.map_color set value "aqua"
$data modify storage mgs:temp _setup.map set from storage mgs:maps $(mode)[{id:"$(map_id)"}].name

