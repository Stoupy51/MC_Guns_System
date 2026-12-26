
#> mgs:v5.6.0/zombies/wunderfizz/move_start
#
# @within	mgs:v5.6.0/dialog/close_then
#			mgs:v5.6.0/zombies/wunderfizz/land_bear [ as @n[tag=mgs.wf_active] & at @s ]
#

execute positioned ^ ^ ^0.22 run summon minecraft:item_display ~ ~-0.82 ~ {Tags:["mgs.wf_bear","mgs.zombies_entity"],item_display:"fixed",billboard:"fixed",transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]}}
loot replace entity @n[type=minecraft:item_display,tag=mgs.wf_bear] contents loot mgs:zombies/roaming_bear
data modify entity @n[type=minecraft:item_display,tag=mgs.wf_bear] Rotation set from entity @s Rotation
scoreboard players set #wf_move_timer mgs.data 100

