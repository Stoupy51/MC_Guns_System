
#> mgs:v5.4.5/actionbar/add_icon_ammo
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/actionbar/add_magazine
#

scoreboard players set #i mgs.data 0
execute if score #i mgs.data < #capacity mgs.data run function mgs:v5.4.5/actionbar/build_icon_loop

