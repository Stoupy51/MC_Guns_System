
#> mgs:v5.4.5/multiplayer/custom/find
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/multiplayer/find_current_loadout with storage mgs:temp _target
#			mgs:v5.4.5/multiplayer/apply_custom_class with storage mgs:temp _target
#			mgs:v5.4.5/multiplayer/custom/card with storage mgs:temp _target
#			mgs:v5.4.5/multiplayer/custom/target with storage mgs:temp _target
#
# @args		id (unknown)
#

data remove storage mgs:temp _loadout
$data modify storage mgs:temp _loadout set from storage mgs:multiplayer custom_loadouts[{id:$(id)}]

