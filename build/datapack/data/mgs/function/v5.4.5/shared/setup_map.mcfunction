
#> mgs:v5.4.5/shared/setup_map
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/zombies/setup with storage mgs:temp _setup
#			mgs:v5.4.5/multiplayer/setup with storage mgs:temp _setup
#			mgs:v5.4.5/missions/setup with storage mgs:temp _setup
#
# @args		mode (string)
#			map_id (unknown)
#

$execute if data storage mgs:maps $(mode)[{id:"$(map_id)"}] run data modify storage mgs:temp _setup.map_color set value "aqua"
$data modify storage mgs:temp _setup.map set from storage mgs:maps $(mode)[{id:"$(map_id)"}].name

