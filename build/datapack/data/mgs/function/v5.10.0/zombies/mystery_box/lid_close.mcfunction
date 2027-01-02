
#> mgs:v5.10.0/zombies/mystery_box/lid_close
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/close_lid [ as @n[tag=mgs.mb_lid,distance=..4] ]
#			mgs:v5.10.0/zombies/mystery_box/move_anim_leave [ as @e[tag=...] ]
#

execute if score @s mgs.mb.roll matches 0 run data merge entity @s {transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.41f,-0.56f],scale:[1f,1f,1f]},start_interpolation:0,interpolation_duration:8}
execute if score @s mgs.mb.roll matches 1 run data merge entity @s {transformation:{left_rotation:[0f,0f,0.7071f,0.7071f],right_rotation:[0f,0f,0f,1f],translation:[0.41f,0f,-0.56f],scale:[1f,1f,1f]},start_interpolation:0,interpolation_duration:8}
execute if score @s mgs.mb.roll matches 2 run data merge entity @s {transformation:{left_rotation:[0f,0f,1f,0f],right_rotation:[0f,0f,0f,1f],translation:[0f,0.41f,-0.56f],scale:[1f,1f,1f]},start_interpolation:0,interpolation_duration:8}
execute if score @s mgs.mb.roll matches 3 run data merge entity @s {transformation:{left_rotation:[0f,0f,0.7071f,-0.7071f],right_rotation:[0f,0f,0f,1f],translation:[-0.41f,0f,-0.56f],scale:[1f,1f,1f]},start_interpolation:0,interpolation_duration:8}

