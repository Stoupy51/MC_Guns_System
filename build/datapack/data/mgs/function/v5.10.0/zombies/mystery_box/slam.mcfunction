
#> mgs:v5.10.0/zombies/mystery_box/slam
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/move_into_sale_box [ as @n[tag=mgs.mystery_box_active] & at @s & positioned ~ ~-0.9 ~ ]
#			mgs:v5.10.0/zombies/mystery_box/move_anim_arrive_step [ as @n[tag=mgs.mystery_box_active] & at @s & positioned ~ ~-0.9 ~ ]
#

function mgs:v5.10.0/zombies/mystery_box/lightning
playsound mgs:zombies/mystery_box/land ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 1.0 1.0

