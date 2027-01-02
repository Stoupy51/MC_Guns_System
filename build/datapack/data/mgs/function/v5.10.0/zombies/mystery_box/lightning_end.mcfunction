
#> mgs:v5.10.0/zombies/mystery_box/lightning_end
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/lightning 14t [ scheduled ]
#

kill @e[tag=mgs.mb_lightning]

# Once landed only: a box in the sky has no light.
execute if score #mb_move_timer mgs.data matches 0 as @e[tag=mgs.mb_beam,tag=!mgs.mb_temp] run data merge entity @s {start_interpolation:0,interpolation_duration:50,transformation:{scale:[1f,48000f,1f]}}

