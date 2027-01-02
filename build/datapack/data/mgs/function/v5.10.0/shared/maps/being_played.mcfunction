
#> mgs:v5.10.0/shared/maps/being_played
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/map/settings_write {map:"mgs:maps $(mode)[$(idx)]"}
#			mgs:v5.10.0/maps/editor/map/delete {map:"mgs:maps $(mode)[$(idx)]"}
#			mgs:v5.10.0/maps/editor/map/enter {map:"mgs:maps $(mode)[$(idx)]"}
#
# @args		map (string)
#

scoreboard players set #same_place mgs.data 0

$execute if data storage mgs:multiplayer game.map unless data storage mgs:multiplayer game{state:"lobby"} run function mgs:v5.10.0/shared/maps/same_place {a:"mgs:multiplayer game.map",b:"$(map)"}
execute if score #same_place mgs.data matches 1 run return run scoreboard players set #being_played mgs.data 1

$execute if data storage mgs:missions game.map unless data storage mgs:missions game{state:"lobby"} run function mgs:v5.10.0/shared/maps/same_place {a:"mgs:missions game.map",b:"$(map)"}
execute if score #same_place mgs.data matches 1 run return run scoreboard players set #being_played mgs.data 1

$execute if data storage mgs:zombies game.map unless data storage mgs:zombies game{state:"lobby"} run function mgs:v5.10.0/shared/maps/same_place {a:"mgs:zombies game.map",b:"$(map)"}
execute if score #same_place mgs.data matches 1 run return run scoreboard players set #being_played mgs.data 1

scoreboard players set #being_played mgs.data 0

