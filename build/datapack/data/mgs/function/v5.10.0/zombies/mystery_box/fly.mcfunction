
#> mgs:v5.10.0/zombies/mystery_box/fly
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/move_anim_leave_step
#			mgs:v5.10.0/zombies/mystery_box/move_anim_transition
#			mgs:v5.10.0/zombies/mystery_box/move_anim_arrive_step
#

execute as @e[tag=mgs.mb_presence,tag=!mgs.mb_temp,tag=!mgs.mb_beam] run function mgs:v5.10.0/zombies/mystery_box/fly_place
execute as @e[tag=mgs.mb_base,tag=!mgs.mb_temp] run data modify entity @s transformation.right_rotation set from storage mgs:temp mb_flight[0].crate
execute as @e[tag=mgs.mb_lid,tag=!mgs.mb_temp] run data modify entity @s transformation.right_rotation set from storage mgs:temp mb_flight[0].lid
data remove storage mgs:temp mb_flight[0]

