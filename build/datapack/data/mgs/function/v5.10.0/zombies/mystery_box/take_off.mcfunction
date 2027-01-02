
#> mgs:v5.10.0/zombies/mystery_box/take_off
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/move_anim_leave [ as @e[tag=...] ]
#			mgs:v5.10.0/zombies/mystery_box/move_anim_transition [ as @e[tag=...] ]
#

data merge entity @s {interpolation_duration:1}

# Sodium looks for it in its width and height, and without them hides it in the sky when its spot is out of sight.
execute if score @s mgs.mb.roll matches 0 run data merge entity @s {width:3f,height:36f}

