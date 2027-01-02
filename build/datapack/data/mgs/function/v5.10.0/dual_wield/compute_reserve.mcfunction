
#> mgs:v5.10.0/dual_wield/compute_reserve
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/ammo/compute_reserve
#

# -1 when the twin loads the magazines of the first gun, already counted.
function mgs:v5.10.0/dual_wield/take_left_magazine
scoreboard players set @s mgs.reserve_ammo -1
data modify storage mgs:temp twin_weapon set from storage mgs:gun right.stats.base_weapon
execute store success score #own_magazines mgs.data run data modify storage mgs:temp twin_weapon set from storage mgs:gun all.stats.base_weapon
execute if score #own_magazines mgs.data matches 1 run scoreboard players set @s mgs.reserve_ammo 0
execute if score #own_magazines mgs.data matches 1 run function mgs:v5.10.0/ammo/reserve/scan with storage mgs:gun all.stats
function mgs:v5.10.0/dual_wield/take_right

