
#> mgs:v5.4.5/maps/editor/delete
#
# @within	mgs:v5.4.5/dialog/close_then
#			string in mgs:v5.4.5/maps/editor/delete_confirm {idx:$(idx),mode:$(mode)}
#
# @args		mode (unknown)
#			idx (unknown)
#

# The maps after it move up one place, and an open session saves to the place its map had.
$execute if entity @a[tag=mgs.map_editor] if data storage mgs:temp map_edit{mode:"$(mode)"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.not_deleted_close_the_map_editor_first_a_map_of_this_mode_is_bei","fallback":"Not deleted: close the map editor first, a map of this mode is being edited.","color":"red"}]
$data remove storage mgs:maps $(mode)[$(idx)]
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.map_deleted","fallback":"Map deleted.","color":"red"}]

$function mgs:v5.4.5/maps/editor/list/$(mode)

