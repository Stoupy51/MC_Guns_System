
#> mgs:v5.10.0/lobby/vote/pick_random
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/multiplayer/resolve with storage mgs:temp _lv_pick
#			mgs:v5.10.0/lobby/zombies/resolve with storage mgs:temp _lv_pick
#			mgs:v5.10.0/lobby/missions/resolve with storage mgs:temp _lv_pick
#
# @args		mode (string)
#

$data modify storage mgs:temp _lv_draw set from storage mgs:lobby $(mode).options
data remove storage mgs:temp _lv_draw[-1]
$data modify storage mgs:temp _lv_pick.map_id set from storage mgs:$(mode) game.map_id
execute if data storage mgs:temp _lv_draw[1] run function mgs:v5.10.0/lobby/vote/skip_last_map with storage mgs:temp _lv_pick

execute store result score #lv_n mgs.data if data storage mgs:temp _lv_draw[]
execute store result score #lv_r mgs.data run random value 0..9999
execute store result storage mgs:temp _lv_pick.i int 1 run scoreboard players operation #lv_r mgs.data %= #lv_n mgs.data
function mgs:v5.10.0/lobby/vote/pick_drawn with storage mgs:temp _lv_pick

