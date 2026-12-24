
#> mgs:v5.4.5/dual_wield/take_left_magazine
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/dual_wield/check_reload
#			mgs:v5.4.5/dual_wield/fill_magazine
#			mgs:v5.4.5/dual_wield/compute_reserve
#

function mgs:v5.4.5/dual_wield/take_left
execute if score @s mgs.zb.in_game matches 1 run data modify storage mgs:gun all.stats.base_weapon set from storage mgs:gun right.stats.base_weapon

