
#> mgs:v5.8.2/ammo/fill_magazine
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/ammo/end_reload
#			mgs:v5.8.2/dual_wield/fill_magazine
#

execute if data storage mgs:config no_magazine unless data storage mgs:gun all.stats.single_reload store result score @s mgs.remaining_bullets run data get storage mgs:gun all.stats.capacity
execute if data storage mgs:config no_magazine if data storage mgs:gun all.stats.single_reload run function mgs:v5.8.2/ammo/single_reload_add_one
execute unless data storage mgs:config no_magazine run function mgs:v5.8.2/ammo/inventory/find with storage mgs:gun all.stats

