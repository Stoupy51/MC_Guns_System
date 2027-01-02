
#> mgs:v5.10.0/maps/editor/list_entry
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/list/multiplayer
#			mgs:v5.10.0/maps/editor/list/zombies
#			mgs:v5.10.0/maps/editor/list/missions
#			mgs:v5.10.0/maps/editor/list_entry
#

data modify storage mgs:temp dialog.actions append value {label:{"text":""},tooltip:[{"text":"","color":"aqua"},{"text":"\n"},{"text":"","color":"gray"}],action:{type:"run_command",command:""}}
data modify storage mgs:temp dialog.actions[-1].label.text set from storage mgs:temp map_menu.maps[0].name
data modify storage mgs:temp dialog.actions[-1].tooltip[0].text set from storage mgs:temp map_menu.maps[0].id
data modify storage mgs:temp dialog.actions[-1].tooltip[2].text set from storage mgs:temp map_menu.maps[0].description
execute store result storage mgs:temp map_menu.page int 1 run scoreboard players get #map_page mgs.data
function mgs:v5.10.0/maps/editor/list_entry_page with storage mgs:temp map_menu

data remove storage mgs:temp map_menu.maps[0]
scoreboard players add #map_page mgs.data 1
execute if data storage mgs:temp map_menu.maps[0] run function mgs:v5.10.0/maps/editor/list_entry

