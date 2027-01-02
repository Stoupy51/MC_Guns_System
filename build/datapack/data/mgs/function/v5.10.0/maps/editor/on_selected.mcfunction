
#> mgs:v5.10.0/maps/editor/on_selected
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/menu {run:"settings"}
#			mgs:v5.10.0/maps/editor/menu {run:"export"}
#			mgs:v5.10.0/maps/editor/menu {run:"delete_confirm"}
#			mgs:v5.10.0/maps/editor/menu {run:"page"}
#			string in mgs:v5.10.0/maps/editor/map/page {run:\"enter\"}
#			string in mgs:v5.10.0/maps/editor/map/page {run:\"duplicate\"}
#			mgs:v5.10.0/maps/editor/add {run:"page"}
#			mgs:v5.10.0/maps/editor/settings_apply {run:"settings_write"}
#			string in mgs:v5.10.0/maps/editor/map/delete_confirm {run:\"delete\"}
#
# @args		run (string)
#

execute unless score @s mgs.ed.map matches 4000.. run return run function mgs:v5.10.0/maps/editor/list/multiplayer

execute if score @s mgs.ed.map matches 4000..4999 run data modify storage mgs:temp map_menu merge value {mode:"multiplayer",list:1710}
execute if score @s mgs.ed.map matches 5000..5999 run data modify storage mgs:temp map_menu merge value {mode:"zombies",list:1711}
execute if score @s mgs.ed.map matches 6000..6999 run data modify storage mgs:temp map_menu merge value {mode:"missions",list:1712}
scoreboard players operation #map_idx mgs.data = @s mgs.ed.map
execute store result storage mgs:temp map_menu.idx int 1 run scoreboard players operation #map_idx mgs.data %= #1000 mgs.data
$function mgs:v5.10.0/maps/editor/map/$(run) with storage mgs:temp map_menu

