
#> mgs:v5.10.0/zombies/escort/redirect_to_monkey
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/monkey/attract [ as @e[tag=...,distance=..40] & at @s ]
#

scoreboard players operation #zb_escort_id mgs.data = @s mgs.zb.escort_id
tag @n[type=minecraft:wandering_trader,tag=mgs.zb_escort,distance=..8,predicate=mgs:v5.10.0/zombies/escort/id_match] add mgs.zb_escort_monkey

