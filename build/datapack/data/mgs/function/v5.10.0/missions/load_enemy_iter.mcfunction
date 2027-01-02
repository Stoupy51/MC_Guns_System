
#> mgs:v5.10.0/missions/load_enemy_iter
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/start
#			mgs:v5.10.0/missions/load_enemy_iter
#

execute store result score #ex mgs.data run data get storage mgs:temp _enemy_iter[0].pos[0]
execute store result score #ez mgs.data run data get storage mgs:temp _enemy_iter[0].pos[2]
execute store result storage mgs:temp _chunk.x int 1 run scoreboard players operation #ex mgs.data += #gm_base_x mgs.data
execute store result storage mgs:temp _chunk.z int 1 run scoreboard players operation #ez mgs.data += #gm_base_z mgs.data
function mgs:v5.10.0/shared/keep_chunk with storage mgs:temp _chunk

data remove storage mgs:temp _enemy_iter[0]
execute if data storage mgs:temp _enemy_iter[0] run function mgs:v5.10.0/missions/load_enemy_iter

