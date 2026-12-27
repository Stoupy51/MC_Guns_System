
#> mgs:v5.6.0/zombies/mystery_box/move_into_sale_box
#
# @within	mgs:v5.6.0/dialog/close_then
#			mgs:v5.6.0/zombies/mystery_box/move_anim_transition [ at @n[tag=mgs.mystery_box_active] ]
#

tag @e[tag=mgs.mb_temp,distance=..3] remove mgs.mb_temp
execute if score #zb_fire_sale_timer mgs.data matches 1.. as @e[tag=mgs.mystery_box_pos] at @s unless entity @e[tag=mgs.mb_presence,distance=..3] positioned ~ ~-0.9 ~ run function mgs:v5.6.0/zombies/mystery_box/summon_presence {extra_tags:',"mgs.mb_temp"'}

# move_anim_tick lands it on this same tick.
execute as @n[tag=mgs.mystery_box_active] at @s positioned ~ ~-0.9 ~ run function mgs:v5.6.0/zombies/mystery_box/slam
scoreboard players set #mb_move_timer mgs.data 0

