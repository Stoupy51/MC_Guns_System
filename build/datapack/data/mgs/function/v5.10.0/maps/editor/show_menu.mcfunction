
#> mgs:v5.10.0/maps/editor/show_menu
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/list/multiplayer
#			mgs:v5.10.0/maps/editor/list/zombies
#			mgs:v5.10.0/maps/editor/list/missions
#			mgs:v5.10.0/maps/editor/map/page
#

execute if data storage mgs:temp map_menu.notice run data modify storage mgs:temp dialog.body append value {type:"minecraft:plain_message",width:300,contents:""}
execute if data storage mgs:temp map_menu.notice run data modify storage mgs:temp dialog.body[-1].contents set from storage mgs:temp map_menu.notice
data remove storage mgs:temp map_menu
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

