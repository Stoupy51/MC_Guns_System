
#> mgs:v5.10.0/actionbar/add_icon_ammo
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/actionbar/add_magazine
#

scoreboard players set #i mgs.data 0
execute if score #i mgs.data < #capacity mgs.data run function mgs:v5.10.0/actionbar/build_icon_loop

