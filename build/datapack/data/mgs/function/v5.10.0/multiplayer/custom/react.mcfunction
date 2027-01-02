
#> mgs:v5.10.0/multiplayer/custom/react
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/toggle_favorite with storage mgs:temp _target
#			mgs:v5.10.0/multiplayer/custom/like with storage mgs:temp _target
#
# @args		pid (unknown)
#			list (unknown)
#			id (unknown)
#			counter (unknown)
#

$execute store success score #reacted mgs.data run data remove storage mgs:multiplayer player_data[{pid:$(pid)}].$(list)[{id:$(id)}]
$execute if score #reacted mgs.data matches 0 run data modify storage mgs:multiplayer player_data[{pid:$(pid)}].$(list) append value {id:$(id)}

$execute store result score #count mgs.data run data get storage mgs:multiplayer custom_loadouts[{id:$(id)}].$(counter)
execute if score #reacted mgs.data matches 0 run scoreboard players add #count mgs.data 1
execute if score #reacted mgs.data matches 1 if score #count mgs.data matches 1.. run scoreboard players remove #count mgs.data 1
$execute store result storage mgs:multiplayer custom_loadouts[{id:$(id)}].$(counter) int 1 run scoreboard players get #count mgs.data

