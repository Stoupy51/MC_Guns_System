
#> mgs:v5.10.0/zombies/wallbuys/process_purchase
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/give_result with storage mgs:temp _wb_weapon
#			mgs:v5.10.0/zombies/wallbuys/on_right_click with storage mgs:temp _wb_weapon
#
# @args		weapon_id (unknown)
#			magazine_id (unknown)
#

scoreboard players set #wb_purchase_done mgs.data 0
scoreboard players set #wb_purchase_mode mgs.data 0

# A refill of the same weapon first, so it is never duplicated.
function mgs:v5.10.0/zombies/wallbuys/try_refill_owned with storage mgs:temp _wb_weapon

# Then the first empty gun slot. A gun in the Pack-a-Punch keeps its own: it comes back there.
$execute if score #wb_purchase_done mgs.data matches 0 unless items entity @s hotbar.1 *[custom_data~{mgs:{gun:true}}] unless score @s mgs.zb.pap_s matches 1 run function mgs:v5.10.0/zombies/wallbuys/give_to_slot {slot:1,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
$execute if score #wb_purchase_done mgs.data matches 0 unless items entity @s hotbar.2 *[custom_data~{mgs:{gun:true}}] unless score @s mgs.zb.pap_s matches 2 run function mgs:v5.10.0/zombies/wallbuys/give_to_slot {slot:2,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
$execute if score #wb_purchase_done mgs.data matches 0 unless items entity @s hotbar.3 *[custom_data~{mgs:{gun:true}}] unless score @s mgs.zb.pap_s matches 3 if score @s mgs.zb.perk.mule_kick matches 1.. run function mgs:v5.10.0/zombies/wallbuys/give_to_slot {slot:3,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}

# Then the selected gun slot.
execute if score #wb_purchase_done mgs.data matches 0 run function mgs:v5.10.0/zombies/wallbuys/replace_selected with storage mgs:temp _wb_weapon

