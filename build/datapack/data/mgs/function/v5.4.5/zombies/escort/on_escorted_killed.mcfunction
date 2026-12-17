
#> mgs:v5.4.5/zombies/escort/on_escorted_killed
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/zombies/on_zombie_dying [ at @s ]
#

tag @s remove mgs.zb_escorted
scoreboard players remove #zb_escort_count mgs.data 1
execute as @n[type=minecraft:wandering_trader,tag=mgs.zb_escort,distance=..8] run function mgs:v5.4.5/zombies/escort/discard_trader

