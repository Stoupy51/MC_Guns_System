
#> mgs:v5.4.5/dual_wield/check_reload
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/ammo/check_reload
#

scoreboard players operation #right_can_reload mgs.data = #can_reload mgs.data
function mgs:v5.4.5/dual_wield/take_left_magazine
execute store result score #can_reload mgs.data run function mgs:v5.4.5/ammo/check_magazine
function mgs:v5.4.5/dual_wield/take_right
scoreboard players operation #can_reload mgs.data > #right_can_reload mgs.data

