
#> mgs:v5.10.0/multiplayer/custom/find
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/find_current_loadout with storage mgs:temp _target
#			mgs:v5.10.0/multiplayer/apply_custom_class with storage mgs:temp _target
#			mgs:v5.10.0/multiplayer/custom/card with storage mgs:temp _target
#			mgs:v5.10.0/multiplayer/custom/target with storage mgs:temp _target
#
# @args		id (unknown)
#

data remove storage mgs:temp _loadout
$data modify storage mgs:temp _loadout set from storage mgs:multiplayer custom_loadouts[{id:$(id)}]

