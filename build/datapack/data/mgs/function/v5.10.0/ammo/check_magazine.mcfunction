
#> mgs:v5.10.0/ammo/check_magazine
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/ammo/check_reload
#			mgs:v5.10.0/dual_wield/check_reload
#

execute store result score #capacity mgs.data run data get storage mgs:gun all.stats.capacity
execute if score @s mgs.remaining_bullets >= #capacity mgs.data run return 0

execute if data storage mgs:config no_magazine run return 2
execute store success score #success mgs.data run function mgs:v5.10.0/ammo/inventory/has_ammo with storage mgs:gun all.stats
execute if score #success mgs.data matches 0 run return 1
return 2

