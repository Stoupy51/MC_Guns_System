
#> mgs:v5.5.0/shared/maps/being_edited
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/shared/maps/select_iter {map:"mgs:temp _map_iter[0]"}
#			mgs:v5.5.0/zombies/start {map:"mgs:zombies game.map"}
#			mgs:v5.5.0/multiplayer/start {map:"mgs:multiplayer game.map"}
#			mgs:v5.5.0/missions/start {map:"mgs:missions game.map"}
#			mgs:v5.5.0/lobby/vote/free_map {map:"mgs:temp _lv_iter[0]"}
#
# @args		map (string)
#

scoreboard players set #being_edited mgs.data 0
execute unless entity @a[tag=mgs.map_editor] run return 0
data modify storage mgs:temp _place set value {edited:{dimension:"minecraft:overworld"},map:{dimension:"minecraft:overworld"}}
data modify storage mgs:temp _place.edited.dimension set from storage mgs:temp map_edit.map.dimension
data modify storage mgs:temp _place.edited.base set from storage mgs:temp map_edit.map.base_coordinates
$data modify storage mgs:temp _place.map.dimension set from storage $(map).dimension
$data modify storage mgs:temp _place.map.base set from storage $(map).base_coordinates

# `data modify ... set` succeeds only when the value changes.
scoreboard players set #being_edited mgs.data 1
execute store success score #other_place mgs.data run data modify storage mgs:temp _place.edited set from storage mgs:temp _place.map
scoreboard players operation #being_edited mgs.data -= #other_place mgs.data

