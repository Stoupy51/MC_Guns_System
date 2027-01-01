
#> mgs:v5.9.1/actionbar/add_left_magazine
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/actionbar/show
#

function mgs:v5.9.1/dual_wield/take_left
function mgs:v5.9.1/actionbar/add_magazine
execute if score @s mgs.reserve_ammo matches 0.. run function mgs:v5.9.1/actionbar/add_reserve
function mgs:v5.9.1/dual_wield/take_right
data modify storage mgs:temp actionbar.list append value "    "

