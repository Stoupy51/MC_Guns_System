
#> mgs:v5.10.0/zombies/mystery_box/pair_slot
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/give_pair {slot:1}
#			mgs:v5.10.0/zombies/mystery_box/give_pair {slot:2}
#			mgs:v5.10.0/zombies/mystery_box/give_pair {slot:3}
#
# @args		slot (int)
#

$item modify entity @s hotbar.$(slot) {type:"minecraft:copy_custom_data",source:{type:"minecraft:storage",source:"mgs:zombies"},ops:[{source:"mystery_box.result.dual_wield",target:"mgs.stats.dual_wield",op:"replace"}]}
$function mgs:v5.10.0/dual_wield/add_suffix {slot:"hotbar.$(slot)"}
$function mgs:v5.10.0/zombies/inventory/scale_magazine_slot {slot:"inventory.$(slot)",index:$(slot),remaining_multiplier:1}
$function mgs:v5.10.0/zombies/bonus/reload_weapon_slot {slot:"hotbar.$(slot)"}

