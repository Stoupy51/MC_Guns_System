
#> mgs:v5.6.0/zombies/mystery_box/move_anim_tick
#
# @within	mgs:v5.6.0/dialog/close_then
#			mgs:v5.6.0/zombies/mystery_box/tick
#

scoreboard players remove #mb_move_timer mgs.data 1

execute if score #mb_move_timer mgs.data matches 350 run function mgs:v5.6.0/zombies/mystery_box/move_anim_leave
execute if score #mb_move_timer mgs.data matches 200..350 run function mgs:v5.6.0/zombies/mystery_box/move_anim_leave_step

execute if score #mb_move_timer mgs.data matches 199 run kill @e[tag=mgs.mb_presence,tag=!mgs.mb_temp,tag=!mgs.mb_beam]
execute if score #mb_move_timer mgs.data matches 199 run kill @e[tag=mgs.mb_beam,tag=!mgs.mb_temp]
execute if score #mb_move_timer mgs.data matches 199 as @n[tag=mgs.mystery_box_active] at @s positioned ~ ~-0.9 ~ run function mgs:v5.6.0/zombies/mystery_box/lightning
execute if score #mb_move_timer mgs.data matches 199 as @n[tag=mgs.mystery_box_active] at @s positioned ~ ~-0.9 ~ run playsound mgs:zombies/mystery_box/poof ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 1.0 1.0
# A Fire Sale that ended while this bear was the last pull finishes its cleanup now.
execute if score #mb_move_timer mgs.data matches 199 if score #mb_fs_cleanup_pending mgs.data matches 1 unless entity @e[tag=mgs.mb_display] run function mgs:v5.6.0/zombies/mystery_box/fire_sale_cleanup

execute if score #mb_move_timer mgs.data matches 99 run function mgs:v5.6.0/zombies/mystery_box/move_anim_transition
execute if score #mb_move_timer mgs.data matches 1..98 run function mgs:v5.6.0/zombies/mystery_box/move_anim_arrive_step
execute if score #mb_move_timer mgs.data matches 0 run function mgs:v5.6.0/zombies/mystery_box/move_anim_land

