
#> mgs:v5.10.0/zombies/monkey/on_bounce
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/on_bounce
#

execute if entity @s[tag=mgs.monkey_landed] run return 0
tag @s add mgs.monkey_landed
playsound mgs:zombies/monkey_bomb/land ambient @a[distance=..24] ~ ~ ~ 1.5

