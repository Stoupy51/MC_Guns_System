
#> mgs:v5.5.0/maps/editor/settings_write
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/maps/editor/settings_apply with storage mgs:temp map_settings.target
#
# @args		mode (unknown)
#			idx (unknown)
#

$function mgs:v5.5.0/shared/maps/being_played {map:"mgs:maps $(mode)[$(idx)]"}
execute if score #being_played mgs.data matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.not_saved_a_game_is_running_on_this_map","fallback":"Not saved: a game is running on this map.","color":"red"}]

$data remove storage mgs:maps $(mode)[$(idx)].time
$data modify storage mgs:maps $(mode)[$(idx)] merge from storage mgs:temp map_settings.fields
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.map_settings_saved","fallback":"Map settings saved.","color":"green"}]
$function mgs:v5.5.0/maps/editor/list/$(mode)

