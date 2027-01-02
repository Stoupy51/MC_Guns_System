
#> mgs:v5.10.0/dual_wield/left_trigger
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#

execute if entity @s[tag=mgs.reloading] run return run scoreboard players remove @s mgs.left_pending 1

scoreboard players set #left_reload mgs.data 0
scoreboard players set @s mgs.ab_force 1
function mgs:v5.10.0/dual_wield/take_left
function mgs:v5.10.0/player/trigger
function mgs:v5.10.0/dual_wield/take_right
execute if score #left_reload mgs.data matches 1 run function mgs:v5.10.0/ammo/reload

