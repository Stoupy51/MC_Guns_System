
#> mgs:v5.4.5/ammo/check_reload
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/ammo/reload
#			mgs:v5.4.5/ammo/single_reload_continue
#

execute store result score #can_reload mgs.data run function mgs:v5.4.5/ammo/check_magazine

execute if data storage mgs:gun all.stats.dual_wield run function mgs:v5.4.5/dual_wield/check_reload

