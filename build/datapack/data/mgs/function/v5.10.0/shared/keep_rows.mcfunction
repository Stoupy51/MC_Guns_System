
#> mgs:v5.10.0/shared/keep_rows
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/keep_columns
#			mgs:v5.10.0/shared/keep_rows
#

execute store result storage mgs:temp _chunk.x int 1 run scoreboard players get #chunk_x mgs.data
execute store result storage mgs:temp _chunk.z int 1 run scoreboard players get #chunk_z mgs.data
function mgs:v5.10.0/shared/keep_chunk with storage mgs:temp _chunk
execute if score #chunk_z mgs.data = #bound_z2 mgs.data run return 1

scoreboard players add #chunk_z mgs.data 16
scoreboard players operation #chunk_z mgs.data < #bound_z2 mgs.data
function mgs:v5.10.0/shared/keep_rows

