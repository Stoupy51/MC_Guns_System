
#> mgs:v5.4.5/shared/keep_columns
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/shared/keep_bounds
#			mgs:v5.4.5/shared/keep_columns
#

scoreboard players operation #chunk_z mgs.data = #bound_z1 mgs.data
function mgs:v5.4.5/shared/keep_rows
execute if score #chunk_x mgs.data = #bound_x2 mgs.data run return 1

# A step of one chunk, the last one shorter to end on the bound.
scoreboard players add #chunk_x mgs.data 16
scoreboard players operation #chunk_x mgs.data < #bound_x2 mgs.data
function mgs:v5.4.5/shared/keep_columns

