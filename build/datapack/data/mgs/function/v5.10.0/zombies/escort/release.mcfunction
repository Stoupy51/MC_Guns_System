
#> mgs:v5.10.0/zombies/escort/release
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/escort/zombie_tick
#			mgs:v5.10.0/zombies/escort/walk_ride
#

execute as @n[type=minecraft:wandering_trader,tag=mgs.zb_escort,distance=..8,predicate=mgs:v5.10.0/zombies/escort/id_match] run function mgs:v5.10.0/zombies/escort/discard_trader
function mgs:v5.10.0/zombies/escort/detach

