
#> mgs:v5.10.0/zombies/mystery_box/spawn_display
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/try_use [ as @n[tag=bs.interaction.target] ]
#

execute if score @s mgs.mb.roll matches 0 run summon minecraft:item_display ~ ~-0.9 ~ {Tags:["mgs.mb_display","mgs.zombies_entity","mgs.mb_display_new"],item_display:"fixed",item:{id:"minecraft:nether_star",count:1,components:{"minecraft:item_model":"air"}},billboard:"fixed",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.6f,0f],scale:[0.4f,0.4f,0.4f]}}
execute if score @s mgs.mb.roll matches 1 run summon minecraft:item_display ~ ~-0.9 ~ {Tags:["mgs.mb_display","mgs.zombies_entity","mgs.mb_display_new"],item_display:"fixed",item:{id:"minecraft:nether_star",count:1,components:{"minecraft:item_model":"air"}},billboard:"fixed",transformation:{left_rotation:[0f,0f,0.7071f,0.7071f],right_rotation:[0f,0f,0f,1f],translation:[0.6f,0f,0f],scale:[0.4f,0.4f,0.4f]}}
execute if score @s mgs.mb.roll matches 2 run summon minecraft:item_display ~ ~-0.9 ~ {Tags:["mgs.mb_display","mgs.zombies_entity","mgs.mb_display_new"],item_display:"fixed",item:{id:"minecraft:nether_star",count:1,components:{"minecraft:item_model":"air"}},billboard:"fixed",transformation:{left_rotation:[0f,0f,1f,0f],right_rotation:[0f,0f,0f,1f],translation:[0f,0.6f,0f],scale:[0.4f,0.4f,0.4f]}}
execute if score @s mgs.mb.roll matches 3 run summon minecraft:item_display ~ ~-0.9 ~ {Tags:["mgs.mb_display","mgs.zombies_entity","mgs.mb_display_new"],item_display:"fixed",item:{id:"minecraft:nether_star",count:1,components:{"minecraft:item_model":"air"}},billboard:"fixed",transformation:{left_rotation:[0f,0f,0.7071f,-0.7071f],right_rotation:[0f,0f,0f,1f],translation:[-0.6f,0f,0f],scale:[0.4f,0.4f,0.4f]}}
tp @n[tag=mgs.mb_display_new] ~ ~-0.9 ~ ~ ~
scoreboard players operation @n[tag=mgs.mb_display_new] mgs.mb.roll = @s mgs.mb.roll

