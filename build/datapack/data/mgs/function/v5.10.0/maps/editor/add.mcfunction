
#> mgs:v5.10.0/maps/editor/add
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/create_apply with storage mgs:temp _new_map
#			mgs:v5.10.0/maps/editor/map/duplicate with storage mgs:temp _new_map
#			mgs:v5.10.0/maps/editor/add with storage mgs:temp _new_map
#
# @args		id (string)
#			mode (string)
#

$data modify storage mgs:temp _new_map.id set value "$(id)_copy"
$execute if data storage mgs:maps $(mode)[{id:"$(id)"}] run return run function mgs:v5.10.0/maps/editor/add with storage mgs:temp _new_map

$data modify storage mgs:temp _new_map.map.id set value "$(id)"
$data modify storage mgs:maps $(mode) append from storage mgs:temp _new_map.map
scoreboard players add #maps_revision mgs.data 1
data modify storage mgs:temp map_menu.notice set value [{"translate":"mgs.map_added_as","fallback":"Map added as ","color":"green"},{"text":"","color":"white"}]
data modify storage mgs:temp map_menu.notice[1].text set from storage mgs:temp _new_map.map.id

# Then the page of the last map of its mode.
$execute store result score @s mgs.ed.map if data storage mgs:maps $(mode)[]
execute if data storage mgs:temp _new_map{mode:"multiplayer"} run scoreboard players add @s mgs.ed.map 3999
execute if data storage mgs:temp _new_map{mode:"zombies"} run scoreboard players add @s mgs.ed.map 4999
execute if data storage mgs:temp _new_map{mode:"missions"} run scoreboard players add @s mgs.ed.map 5999
data remove storage mgs:temp _new_map
function mgs:v5.10.0/maps/editor/on_selected {run:"page"}

