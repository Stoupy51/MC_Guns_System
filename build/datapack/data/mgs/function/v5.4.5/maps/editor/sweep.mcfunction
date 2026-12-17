
#> mgs:v5.4.5/maps/editor/sweep
#
# @within	mgs:v5.4.5/tick
#			mgs:v5.4.5/dialog/close_then
#

execute as @e[type=minecraft:marker,tag=mgs.map_element] run function mgs:v5.4.5/maps/editor/session_check
execute as @e[type=minecraft:item_display,tag=mgs.editor_display] run function mgs:v5.4.5/maps/editor/session_check
execute as @e[type=minecraft:block_display,tag=mgs.editor_display] run function mgs:v5.4.5/maps/editor/session_check

