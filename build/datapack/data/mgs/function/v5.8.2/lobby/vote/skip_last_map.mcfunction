
#> mgs:v5.8.2/lobby/vote/skip_last_map
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/lobby/vote/pick_random with storage mgs:temp _lv_pick
#
# @args		map_id (unknown)
#

$data remove storage mgs:temp _lv_draw[{map_id:"$(map_id)"}]

