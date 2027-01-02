
#> mgs:v5.10.0/shared/maps/being_edited
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/maps/select_iter {map:"mgs:temp _map_iter[0]"}
#			mgs:v5.10.0/zombies/start {map:"mgs:zombies game.map"}
#			mgs:v5.10.0/multiplayer/start {map:"mgs:multiplayer game.map"}
#			mgs:v5.10.0/missions/start {map:"mgs:missions game.map"}
#			mgs:v5.10.0/lobby/vote/free_map {map:"mgs:temp _lv_iter[0]"}
#
# @args		map (string)
#

scoreboard players set #being_edited mgs.data 0
scoreboard players set #same_place mgs.data 0
$execute if data storage mgs:temp map_edit.map run function mgs:v5.10.0/shared/maps/same_place {a:"mgs:temp map_edit.map",b:"$(map)"}
execute if entity @a[tag=mgs.map_editor] run scoreboard players operation #being_edited mgs.data = #same_place mgs.data

