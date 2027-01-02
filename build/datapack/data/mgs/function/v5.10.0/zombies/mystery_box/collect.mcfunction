
#> mgs:v5.10.0/zombies/mystery_box/collect
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/box_click
#

data modify storage mgs:zombies mystery_box.result set from entity @n[tag=mgs.mb_display,distance=..3] item.components."minecraft:custom_data".mgs.mb_result

scoreboard players set #wb_purchase_done mgs.data 0
scoreboard players set #wb_purchase_mode mgs.data -1
execute if data storage mgs:zombies mystery_box.result.weapon_id run function mgs:v5.10.0/zombies/mystery_box/give_result

# A failed give (invalid selected slot) keeps the result for a retry.
execute if score #wb_purchase_done mgs.data matches 0 run return 0

execute if data storage mgs:zombies mystery_box.result.weapon_id run function mgs:v5.10.0/zombies/mystery_box/capture_collected_name with storage mgs:zombies mystery_box.result

tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.you_collected","fallback":"You collected ","color":"green"},{"storage":"mgs:temp","nbt":"_mb_collected_name","interpret":true},[{"text":" ","color":"green"}, {"translate":"mgs.from_the_mystery_box","fallback":"from the Mystery Box."}],[" ",{"text":"+3 XP","color":"gold"}]]
function mgs:v5.10.0/progression/zb/award_mystery_box
playsound minecraft:entity.experience_orb.pickup ambient @s ~ ~ ~ 0.8 1.25
playsound mgs:zombies/mystery_box/close ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 1.0 1.0

# The buyer lives on the display, so nothing to clear on the player.
execute as @n[tag=mgs.mb_display,distance=..3] at @s run function mgs:v5.10.0/zombies/mystery_box/reset_one

