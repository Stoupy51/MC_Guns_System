
#> mgs:v5.10.0/zombies/mystery_box/lid_open
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/open_lid [ as @n[tag=mgs.mb_lid,distance=..4] ]
#

execute if score @s mgs.mb.roll matches 0 run data merge entity @s {transformation:{left_rotation:[-0.766f,0f,0f,0.643f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.41f,-0.56f],scale:[1f,1f,1f]},start_interpolation:0,interpolation_duration:8}
execute if score @s mgs.mb.roll matches 1 run data merge entity @s {transformation:{left_rotation:[-0.5416f,-0.5416f,0.4547f,0.4547f],right_rotation:[0f,0f,0f,1f],translation:[0.41f,0f,-0.56f],scale:[1f,1f,1f]},start_interpolation:0,interpolation_duration:8}
execute if score @s mgs.mb.roll matches 2 run data merge entity @s {transformation:{left_rotation:[0f,-0.766f,0.643f,0f],right_rotation:[0f,0f,0f,1f],translation:[0f,0.41f,-0.56f],scale:[1f,1f,1f]},start_interpolation:0,interpolation_duration:8}
execute if score @s mgs.mb.roll matches 3 run data merge entity @s {transformation:{left_rotation:[0.5416f,-0.5416f,0.4547f,-0.4547f],right_rotation:[0f,0f,0f,1f],translation:[-0.41f,0f,-0.56f],scale:[1f,1f,1f]},start_interpolation:0,interpolation_duration:8}

