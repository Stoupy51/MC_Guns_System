
#> mgs:v5.10.0/zombies/mystery_box/move_anim_arrive_step
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/move_anim_tick
#

function mgs:v5.10.0/zombies/mystery_box/fly
execute if score #mb_move_timer mgs.data matches 5 as @n[tag=mgs.mystery_box_active] at @s positioned ~ ~-0.9 ~ run function mgs:v5.10.0/zombies/mystery_box/slam

