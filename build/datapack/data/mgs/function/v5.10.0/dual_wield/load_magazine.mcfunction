
#> mgs:v5.10.0/dual_wield/load_magazine
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/ammo/copy_data
#			mgs:v5.10.0/dual_wield/add_twin
#

# None without a twin, and a full one for a twin that never shot.
scoreboard players set @s mgs.left_bullets 0
execute unless data storage mgs:gun all.stats.dual_wield run return 0
execute store result score @s mgs.left_bullets run data get storage mgs:gun all.stats.capacity
execute if data storage mgs:gun all.stats.dual_wield.stats store result score @s mgs.left_bullets run data get storage mgs:gun all.stats.dual_wield.stats.capacity
execute if data storage mgs:gun all.stats.dual_wield.remaining_bullets store result score @s mgs.left_bullets run data get storage mgs:gun all.stats.dual_wield.remaining_bullets

