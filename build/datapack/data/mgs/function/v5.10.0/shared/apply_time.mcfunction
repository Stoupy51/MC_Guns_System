
#> mgs:v5.10.0/shared/apply_time
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/preload_complete {mode:"zombies"}
#			mgs:v5.10.0/multiplayer/preload_complete {mode:"multiplayer"}
#			mgs:v5.10.0/missions/preload_complete {mode:"missions"}
#
# @args		mode (string)
#

$execute unless data storage mgs:$(mode) game.map.time run return 0
$data modify storage mgs:temp _time.biome set from storage mgs:$(mode) game.map.time

scoreboard players operation #time_x1 mgs.data = #gm_base_x mgs.data
scoreboard players remove #time_x1 mgs.data 48
$execute if data storage mgs:$(mode) game.map.boundaries[1] run scoreboard players operation #time_x1 mgs.data = #bound_x1 mgs.data
execute store result storage mgs:temp _time.x1 int 1 run scoreboard players remove #time_x1 mgs.data 16

scoreboard players operation #time_z1 mgs.data = #gm_base_z mgs.data
scoreboard players remove #time_z1 mgs.data 48
$execute if data storage mgs:$(mode) game.map.boundaries[1] run scoreboard players operation #time_z1 mgs.data = #bound_z1 mgs.data
execute store result storage mgs:temp _time.z1 int 1 run scoreboard players remove #time_z1 mgs.data 16

scoreboard players operation #time_x2 mgs.data = #gm_base_x mgs.data
scoreboard players add #time_x2 mgs.data 48
$execute if data storage mgs:$(mode) game.map.boundaries[1] run scoreboard players operation #time_x2 mgs.data = #bound_x2 mgs.data
execute store result storage mgs:temp _time.x2 int 1 run scoreboard players add #time_x2 mgs.data 16

scoreboard players operation #time_z2 mgs.data = #gm_base_z mgs.data
scoreboard players add #time_z2 mgs.data 48
$execute if data storage mgs:$(mode) game.map.boundaries[1] run scoreboard players operation #time_z2 mgs.data = #bound_z2 mgs.data
execute store result storage mgs:temp _time.z2 int 1 run scoreboard players add #time_z2 mgs.data 16

execute store result storage mgs:temp _time.limit int 1 run gamerule max_block_modifications
function mgs:v5.10.0/shared/paint_time with storage mgs:temp _time

