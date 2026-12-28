
#> mgs:v5.8.1/dual_wield/refill
#
# @within	mgs:v5.8.1/dialog/close_then
#			mgs:v5.8.1/zombies/bonus/reload_weapon_slot {slot:"$(slot)"}
#
# @args		slot (string)
#

data modify storage mgs:temp left_bullets set from storage mgs:temp components."minecraft:custom_data".mgs.stats.capacity
data modify storage mgs:temp left_bullets set from storage mgs:temp components."minecraft:custom_data".mgs.stats.dual_wield.stats.capacity
$item modify entity @s $(slot) mgs:v5.8.1/update_left_ammo
$execute if items entity @s $(slot) *[custom_data~{mgs:{stats:{remaining_bullets:-1}}}] store result score @s mgs.left_bullets run data get storage mgs:temp left_bullets

