
#> mgs:v5.10.0/maps/editor/tick
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#

execute if score @s mgs.ed.session < #ed_session mgs.data run return run function mgs:v5.10.0/maps/editor/leave_ended

# Nearest element within 5 blocks; genuinely per player.
tag @s add mgs.check_nearest
execute as @n[type=minecraft:marker,tag=mgs.map_element,distance=..5] run function mgs:v5.10.0/maps/editor/actionbar_nearest
tag @s remove mgs.check_nearest

# Everything else is map-wide but this runs per editing player, so it is done once per tick, by whoever gets here first.
execute unless score #ed_global_tick mgs.data = #total_tick mgs.data run function mgs:v5.10.0/maps/editor/global_tick

