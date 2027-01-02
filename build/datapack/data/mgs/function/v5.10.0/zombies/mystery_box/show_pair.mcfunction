
#> mgs:v5.10.0/zombies/mystery_box/show_pair
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/show_result_one with storage mgs:zombies mystery_box.result
#
# @args		weapon_id (unknown)
#

$data modify entity @s item.components."minecraft:item_model" set value "mgs:pair/$(weapon_id)"
data modify entity @s item.components."minecraft:custom_data".mgs.stats.dual_wield set from storage mgs:zombies mystery_box.result.dual_wield
function mgs:v5.10.0/dual_wield/add_suffix {slot:"contents"}

