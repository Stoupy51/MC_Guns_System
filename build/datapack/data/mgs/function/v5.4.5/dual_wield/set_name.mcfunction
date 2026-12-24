
#> mgs:v5.4.5/dual_wield/set_name
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/dual_wield/add_suffix with storage mgs:temp pair_name
#
# @args		slot (unknown)
#			name (unknown)
#

$item modify entity @s $(slot) {type:"minecraft:set_components",components:{"minecraft:item_name":$(name)}}

