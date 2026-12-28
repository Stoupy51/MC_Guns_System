
#> mgs:v5.8.1/actionbar/free
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.8.1/player/tick
#			mgs:v5.8.1/dialog/close_then
#

scoreboard players set @s mgs.ab_force 1
execute unless data storage mgs:gun all.gun run title @s actionbar ""

