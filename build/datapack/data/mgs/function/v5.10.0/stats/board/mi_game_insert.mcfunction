
#> mgs:v5.10.0/stats/board/mi_game_insert
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/mi_game with storage mgs:temp _lb
#
# @args		map_id (unknown)
#

$data modify storage mgs:temp _lb.path set value 'mi_map."$(map_id)"'
function mgs:v5.10.0/stats/board/insert with storage mgs:temp _lb
$data remove storage mgs:stats leaderboards.mi_map."$(map_id)"[100]

