
#> mgs:v5.10.0/zombies/pap/anim/add_twin
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/anim/apply_cosmetics_to_display [ at @s ]
#

data modify entity @s transformation.translation[0] set value 0.3f
summon minecraft:item_display ~ ~ ~ {Tags:["mgs.pap_twin","mgs.zombies_entity"],item_display:"fixed",transformation:{left_rotation:[0f,1f,0f,0f],right_rotation:[0f,0f,0f,1f],translation:[-0.3f,0f,0f],scale:[0.4f,0.4f,0.4f]}}
data modify entity @n[type=minecraft:item_display,tag=mgs.pap_twin] item set from entity @s item
data modify entity @n[type=minecraft:item_display,tag=mgs.pap_twin] item.components."minecraft:item_model" set from entity @s item.components."minecraft:custom_data".mgs.stats.dual_wield.model
data modify entity @n[type=minecraft:item_display,tag=mgs.pap_twin] Rotation set from entity @s Rotation
ride @n[type=minecraft:item_display,tag=mgs.pap_twin] mount @s

