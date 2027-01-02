
#> mgs:v5.10.0/lobby/practice/check
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#

execute if dimension mgs:multiplayer if entity @s[x=-56,y=69,z=-3,dx=38,dy=3,dz=5,gamemode=!spectator] unless score @s mgs.mp.in_game matches 1.. unless score @s mgs.zb.in_game matches 1.. unless score @s mgs.mi.in_game matches 1.. if block -34 68 7 minecraft:target run return 1
clear @s *[custom_data~{mgs_loan:true}]
tag @s remove mgs.practice

