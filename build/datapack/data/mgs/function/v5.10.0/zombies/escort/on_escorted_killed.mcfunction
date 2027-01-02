
#> mgs:v5.10.0/zombies/escort/on_escorted_killed
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/on_zombie_dying [ at @s ]
#

tag @s remove mgs.zb_escorted
scoreboard players remove #zb_escort_count mgs.data 1
scoreboard players operation #zb_escort_id mgs.data = @s mgs.zb.escort_id
execute as @n[type=minecraft:wandering_trader,tag=mgs.zb_escort,distance=..8,predicate=mgs:v5.10.0/zombies/escort/id_match] run function mgs:v5.10.0/zombies/escort/discard_trader

