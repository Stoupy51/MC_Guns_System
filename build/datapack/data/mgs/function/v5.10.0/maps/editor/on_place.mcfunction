
#> mgs:v5.10.0/maps/editor/on_place
#
# @executed	as the player & at current position
#
# @within	advancement mgs:v5.10.0/maps/editor/on_place
#			mgs:v5.10.0/dialog/close_then
#

advancement revoke @s only mgs:v5.10.0/maps/editor/on_place

execute unless score @s mgs.mp.map_edit matches 1 run return fail

# The bat the egg spawned (tagged through entity_data).
tag @s add mgs.ed_placer
execute as @n[tag=mgs.new_element] at @s run function mgs:v5.10.0/maps/editor/process_element
tag @s remove mgs.ed_placer

