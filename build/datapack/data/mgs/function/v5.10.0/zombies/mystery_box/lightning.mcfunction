
#> mgs:v5.10.0/zombies/mystery_box/lightning
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/sale_box_vanish
#			mgs:v5.10.0/zombies/mystery_box/move_anim_tick [ as @n[tag=mgs.mystery_box_active] & at @s & positioned ~ ~-0.9 ~ ]
#			mgs:v5.10.0/zombies/mystery_box/move_anim_transition [ as @n[tag=mgs.mystery_box_active] & at @s & positioned ~ ~-0.9 ~ ]
#			mgs:v5.10.0/zombies/mystery_box/slam
#

summon minecraft:item_display ~ ~ ~ {Tags:["mgs.mb_lightning","mgs.zombies_entity"],item_display:"fixed",item:{id:"minecraft:chest",count:1,components:{"minecraft:item_model":"mgs:mystery_box_lightning"}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-1.9f,0f],scale:[1.67f,4000f,1.67f]}}
particle minecraft:end_rod ~ ~-0.5 ~ 1.2 0.6 1.2 0.02 25 force @a[distance=..64]
schedule function mgs:v5.10.0/zombies/mystery_box/lightning_end 14t

