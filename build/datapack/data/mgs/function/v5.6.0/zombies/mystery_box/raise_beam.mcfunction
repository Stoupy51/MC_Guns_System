
#> mgs:v5.6.0/zombies/mystery_box/raise_beam
#
# @within	mgs:v5.6.0/dialog/close_then
#			mgs:v5.6.0/zombies/mystery_box/summon_presence [ as @n[tag=mgs.mb_beam] ]
#			mgs:v5.6.0/zombies/mystery_box/move_anim_land [ as @n[tag=mgs.mystery_box_active] & at @s & positioned ~ ~-0.9 ~ & as @e[tag=...] ]
#

execute if score @s mgs.mb.roll matches 0 run execute positioned ^ ^-0.7 ^-0.05 run tp @s ~ ~ ~ ~ 0
execute if score @s mgs.mb.roll matches 1 run execute positioned ^0.7 ^ ^-0.05 run tp @s ~ ~ ~ ~ 0
execute if score @s mgs.mb.roll matches 2 run execute positioned ^ ^0.7 ^-0.05 run tp @s ~ ~ ~ ~ 0
execute if score @s mgs.mb.roll matches 3 run execute positioned ^-0.7 ^ ^-0.05 run tp @s ~ ~ ~ ~ 0

# Sodium looks for it in its width and height, and without them hides it with the box behind a wall.
data merge entity @s {view_range:4f,width:2.4f,height:48f,transformation:{left_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,48000f,1f]}}

