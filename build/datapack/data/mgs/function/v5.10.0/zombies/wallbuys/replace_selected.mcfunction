
#> mgs:v5.10.0/zombies/wallbuys/replace_selected
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/process_purchase with storage mgs:temp _wb_weapon
#
# @args		weapon_id (unknown)
#			magazine_id (unknown)
#

execute store result score #wb_sel mgs.data run data get entity @s SelectedItemSlot
$execute if score #wb_sel mgs.data matches 1 if items entity @s hotbar.1 *[custom_data~{mgs:{gun:true}}] run function mgs:v5.10.0/zombies/wallbuys/give_to_slot {slot:1,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
$execute if score #wb_sel mgs.data matches 2 if items entity @s hotbar.2 *[custom_data~{mgs:{gun:true}}] run function mgs:v5.10.0/zombies/wallbuys/give_to_slot {slot:2,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
$execute if score #wb_sel mgs.data matches 3 if items entity @s hotbar.3 *[custom_data~{mgs:{gun:true}}] run function mgs:v5.10.0/zombies/wallbuys/give_to_slot {slot:3,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}
execute if score #wb_purchase_done mgs.data matches 1 run return run scoreboard players set #wb_purchase_mode mgs.data 3

scoreboard players operation @s mgs.zb.points += #wb_price mgs.data
function mgs:v5.10.0/zombies/wallbuys/deny_hold_valid_slot
scoreboard players set #wb_purchase_mode mgs.data -1

