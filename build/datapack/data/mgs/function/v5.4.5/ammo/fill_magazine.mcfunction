
#> mgs:v5.4.5/ammo/fill_magazine
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/ammo/end_reload
#			mgs:v5.4.5/dual_wield/fill_magazine
#

execute if data storage mgs:config no_magazine unless data storage mgs:gun all.stats.single_reload store result score @s mgs.remaining_bullets run data get storage mgs:gun all.stats.capacity
execute if data storage mgs:config no_magazine if data storage mgs:gun all.stats.single_reload run function mgs:v5.4.5/ammo/single_reload_add_one
execute unless data storage mgs:config no_magazine run function mgs:v5.4.5/ammo/inventory/find with storage mgs:gun all.stats

