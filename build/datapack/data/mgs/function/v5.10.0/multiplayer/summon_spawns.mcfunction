
#> mgs:v5.10.0/multiplayer/summon_spawns
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/preload_complete
#

data modify storage mgs:temp _spawn_iter set from storage mgs:multiplayer game.map.spawning_points.red
data modify storage mgs:temp _spawn_tag set value "mgs.spawn_red"
execute if data storage mgs:temp _spawn_iter[0] run function mgs:v5.10.0/multiplayer/summon_spawn_iter

data modify storage mgs:temp _spawn_iter set from storage mgs:multiplayer game.map.spawning_points.blue
data modify storage mgs:temp _spawn_tag set value "mgs.spawn_blue"
execute if data storage mgs:temp _spawn_iter[0] run function mgs:v5.10.0/multiplayer/summon_spawn_iter

data modify storage mgs:temp _spawn_iter set from storage mgs:multiplayer game.map.spawning_points.general
data modify storage mgs:temp _spawn_tag set value "mgs.spawn_general"
execute if data storage mgs:temp _spawn_iter[0] run function mgs:v5.10.0/multiplayer/summon_spawn_iter

# On a map without general spawns, a free for all uses the ones of both teams.
execute if data storage mgs:multiplayer game{gamemode:"ffa"} unless entity @e[type=minecraft:marker,tag=mgs.spawn_general] run tag @e[type=minecraft:marker,tag=mgs.spawn_point,tag=mgs.multiplayer_entity] add mgs.spawn_general

