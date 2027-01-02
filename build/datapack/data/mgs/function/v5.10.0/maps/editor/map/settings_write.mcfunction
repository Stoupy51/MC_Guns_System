
#> mgs:v5.10.0/maps/editor/map/settings_write
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/on_selected with storage mgs:temp map_menu
#
# @args		mode (unknown)
#			idx (unknown)
#

$function mgs:v5.10.0/shared/maps/being_played {map:"mgs:maps $(mode)[$(idx)]"}
data modify storage mgs:temp map_menu.notice set value {"translate":"mgs.not_saved_a_game_is_running_on_this_map","fallback":"Not saved: a game is running on this map.","color":"red"}
execute if score #being_played mgs.data matches 1 run return run function mgs:v5.10.0/maps/editor/map/page with storage mgs:temp map_menu

$data remove storage mgs:maps $(mode)[$(idx)].time
$data modify storage mgs:maps $(mode)[$(idx)] merge from storage mgs:temp map_settings.fields
scoreboard players add #maps_revision mgs.data 1
data modify storage mgs:temp map_menu.notice set value {"translate":"mgs.map_settings_saved","fallback":"Map settings saved.","color":"green"}
function mgs:v5.10.0/maps/editor/map/page with storage mgs:temp map_menu

