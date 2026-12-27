
#> mgs:v5.6.0/zombies/mystery_box/summon_sale_boxes
#
# @within	mgs:v5.6.0/dialog/close_then
#			mgs:v5.6.0/zombies/mystery_box/fire_sale_start
#			mgs:v5.6.0/zombies/mystery_box/move_into_sale_box
#

execute as @e[tag=mgs.mystery_box_pos,tag=!mgs.mystery_box_active] at @s unless entity @e[tag=mgs.mb_presence,distance=..3] positioned ~ ~-0.9 ~ run function mgs:v5.6.0/zombies/mystery_box/summon_presence {extra_tags:',"mgs.mb_temp"'}

