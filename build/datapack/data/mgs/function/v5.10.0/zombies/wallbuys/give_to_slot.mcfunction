
#> mgs:v5.10.0/zombies/wallbuys/give_to_slot
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/dual_wield/give_zombies with storage mgs:temp pair_slot
#			mgs:v5.10.0/zombies/wallbuys/process_purchase {slot:1,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
#			mgs:v5.10.0/zombies/wallbuys/process_purchase {slot:2,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
#			mgs:v5.10.0/zombies/wallbuys/process_purchase {slot:3,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
#			mgs:v5.10.0/zombies/wallbuys/replace_selected {slot:1,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
#			mgs:v5.10.0/zombies/wallbuys/replace_selected {slot:2,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
#			mgs:v5.10.0/zombies/wallbuys/replace_selected {slot:3,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
#
# @args		slot (int)
#			weapon_id (string)
#			magazine_id (string)
#

$loot replace entity @s hotbar.$(slot) loot mgs:i/$(weapon_id)

scoreboard players set #wb_mag_given mgs.data 0
$execute store success score #wb_mag_given mgs.data run loot replace entity @s inventory.$(slot) loot mgs:i/$(magazine_id)
$execute if score #wb_mag_given mgs.data matches 0 run item replace entity @s inventory.$(slot) with air

$function mgs:v5.10.0/zombies/inventory/apply_slot_tag {slot:"hotbar.$(slot)",group:"hotbar",index:$(slot)}
$execute if score #wb_mag_given mgs.data matches 1 run function mgs:v5.10.0/zombies/inventory/apply_slot_tag {slot:"inventory.$(slot)",group:"inventory",index:$(slot)}
$execute if score #wb_mag_given mgs.data matches 1 run function mgs:v5.10.0/zombies/inventory/scale_magazine_slot {slot:"inventory.$(slot)",index:$(slot),remaining_multiplier:1}

$function mgs:v5.10.0/zombies/bonus/reload_weapon_slot {slot:"hotbar.$(slot)"}

scoreboard players set #wb_purchase_done mgs.data 1
scoreboard players set #wb_purchase_mode mgs.data 1

