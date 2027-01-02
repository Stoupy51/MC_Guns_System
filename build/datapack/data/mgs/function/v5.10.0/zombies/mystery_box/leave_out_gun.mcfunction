
#> mgs:v5.10.0/zombies/mystery_box/leave_out_gun
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/leave_out_walls with storage mgs:temp _mb_map.wallbuys[0]
#
# @args		weapon_id (unknown)
#

$execute unless data storage mgs:zombies mystery_box_catalog.$(weapon_id).dual_wield run data modify storage mgs:temp _mb_src[{weapon_id:"$(weapon_id)"}].weight set value 0

