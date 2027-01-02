
#> mgs:v5.10.0/stats/board/mi_game_dimension
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/mi_game with storage mgs:temp _lb
#
# @args		map_id (unknown)
#

$data modify storage mgs:temp _lb.dimension set from storage mgs:maps missions[{id:"$(map_id)"}].dimension

