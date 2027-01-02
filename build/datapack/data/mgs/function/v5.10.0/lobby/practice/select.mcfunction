
#> mgs:v5.10.0/lobby/practice/select
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute if dimension mgs:multiplayer if entity @s[x=-56,y=69,z=-3,dx=38,dy=3,dz=5,gamemode=!spectator] unless score @s mgs.mp.in_game matches 1.. unless score @s mgs.zb.in_game matches 1.. unless score @s mgs.mi.in_game matches 1.. if block -34 68 7 minecraft:target run return run function mgs:v5.10.0/lobby/practice/borrow

