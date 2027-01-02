
#> mgs:v5.10.0/maps/editor/map/delete
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/on_selected with storage mgs:temp map_menu
#
# @args		mode (unknown)
#			idx (unknown)
#

# The maps after it move up one place, and an open session saves to the place its map had.
data modify storage mgs:temp map_menu.notice set value {"translate":"mgs.not_deleted_close_the_map_editor_first_a_map_of_this_mode_is_bei","fallback":"Not deleted: close the map editor first, a map of this mode is being edited.","color":"red"}
$execute if entity @a[tag=mgs.map_editor] if data storage mgs:temp map_edit{mode:"$(mode)"} run return run function mgs:v5.10.0/maps/editor/map/page with storage mgs:temp map_menu

$function mgs:v5.10.0/shared/maps/being_played {map:"mgs:maps $(mode)[$(idx)]"}
data modify storage mgs:temp map_menu.notice set value {"translate":"mgs.not_deleted_a_game_is_running_on_this_map","fallback":"Not deleted: a game is running on this map.","color":"red"}
execute if score #being_played mgs.data matches 1 run return run function mgs:v5.10.0/maps/editor/map/page with storage mgs:temp map_menu

$data remove storage mgs:maps $(mode)[$(idx)]
scoreboard players add #maps_revision mgs.data 1
data modify storage mgs:temp map_menu.notice set value {"translate":"mgs.map_deleted","fallback":"Map deleted.","color":"red"}
$function mgs:v5.10.0/maps/editor/list/$(mode)

# The page another operator has open may be of a map that moved: its buttons bring back the list.
scoreboard players reset @a mgs.ed.map

