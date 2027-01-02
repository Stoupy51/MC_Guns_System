
#> mgs:v5.10.0/zombies/wallbuys/refill_owned
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/try_refill_owned {slot:1,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
#			mgs:v5.10.0/zombies/wallbuys/try_refill_owned {slot:2,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
#			mgs:v5.10.0/zombies/wallbuys/try_refill_owned {slot:3,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
#
# @args		slot (int)
#			magazine_id (string)
#

$function mgs:v5.10.0/zombies/wallbuys/check_mag_not_full {slot:"inventory.$(slot)"}
scoreboard players set #wb_purchase_done mgs.data 1
scoreboard players set #wb_purchase_mode mgs.data 4
execute if score #wb_mag_not_full mgs.data matches 0 run return 0

$execute unless items entity @s inventory.$(slot) *[custom_data~{mgs:{magazine:true}}] run function mgs:v5.10.0/zombies/wallbuys/give_missing_mag {slot:$(slot),magazine_id:"$(magazine_id)"}
$function mgs:v5.10.0/zombies/bonus/reload_weapon_slot {slot:"hotbar.$(slot)"}
$execute if items entity @s inventory.$(slot) *[custom_data~{mgs:{magazine:true}}] run function mgs:v5.10.0/zombies/bonus/refill_magazine {slot:"inventory.$(slot)"}

$function mgs:v5.10.0/zombies/inventory/apply_slot_tag {slot:"hotbar.$(slot)",group:"hotbar",index:$(slot)}
$execute if items entity @s inventory.$(slot) *[custom_data~{mgs:{magazine:true}}] run function mgs:v5.10.0/zombies/inventory/apply_slot_tag {slot:"inventory.$(slot)",group:"inventory",index:$(slot)}
scoreboard players set #wb_purchase_mode mgs.data 2

