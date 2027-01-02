
#> mgs:v5.10.0/shared/maps/same_place
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/maps/being_edited {a:"mgs:temp map_edit.map",b:"$(map)"}
#			mgs:v5.10.0/shared/maps/being_played {a:"mgs:multiplayer game.map",b:"$(map)"}
#			mgs:v5.10.0/shared/maps/being_played {a:"mgs:missions game.map",b:"$(map)"}
#			mgs:v5.10.0/shared/maps/being_played {a:"mgs:zombies game.map",b:"$(map)"}
#
# @args		a (string)
#			b (string)
#

data modify storage mgs:temp _place set value {a:{dimension:"minecraft:overworld"},b:{dimension:"minecraft:overworld"}}
$data modify storage mgs:temp _place.a.dimension set from storage $(a).dimension
$data modify storage mgs:temp _place.a.base set from storage $(a).base_coordinates
$data modify storage mgs:temp _place.b.dimension set from storage $(b).dimension
$data modify storage mgs:temp _place.b.base set from storage $(b).base_coordinates

# `data modify ... set` succeeds only when the value changes.
scoreboard players set #same_place mgs.data 1
execute store success score #other_place mgs.data run data modify storage mgs:temp _place.a set from storage mgs:temp _place.b
scoreboard players operation #same_place mgs.data -= #other_place mgs.data

