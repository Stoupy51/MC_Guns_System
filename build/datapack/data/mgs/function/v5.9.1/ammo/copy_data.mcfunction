
#> mgs:v5.9.1/ammo/copy_data
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/switch/on_weapon_switch
#

execute unless data storage mgs:gun all.stats{remaining_bullets:-1} run function mgs:v5.9.1/dual_wield/load_magazine


execute store result score #count mgs.data run data get storage mgs:gun all.stats.remaining_bullets
execute if score #count mgs.data matches -1 run function mgs:v5.9.1/ammo/take_back with storage mgs:gun all.stats
scoreboard players operation @s mgs.remaining_bullets = #count mgs.data

data modify storage mgs:gun all.stats.remaining_bullets set value -1
item modify entity @s weapon.mainhand mgs:v5.9.1/update_stats

