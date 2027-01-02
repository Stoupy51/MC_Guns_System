
#> mgs:v5.10.0/shared/keep_bounds
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/start {mode:"zombies"}
#			mgs:v5.10.0/multiplayer/start {mode:"multiplayer"}
#			mgs:v5.10.0/missions/start {mode:"missions"}
#
# @args		mode (string)
#

scoreboard players operation #chunk_x mgs.data = #bound_x2 mgs.data
scoreboard players operation #chunk_z mgs.data = #bound_z2 mgs.data
scoreboard players operation #chunk_x mgs.data -= #bound_x1 mgs.data
scoreboard players operation #chunk_z mgs.data -= #bound_z1 mgs.data
execute if score #chunk_x mgs.data matches 4096.. run return fail
execute if score #chunk_z mgs.data matches 4096.. run return fail
scoreboard players operation #chunk_x mgs.data *= #chunk_z mgs.data
execute if score #chunk_x mgs.data matches 65536.. run return fail

$data modify storage mgs:temp _chunk.mode set value "$(mode)"
scoreboard players operation #chunk_x mgs.data = #bound_x1 mgs.data
function mgs:v5.10.0/shared/keep_columns

