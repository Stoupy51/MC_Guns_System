
#> mgs:v5.8.2/lobby/vote/pick_drawn
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/lobby/vote/pick_random with storage mgs:temp _lv_pick
#
# @args		mode (unknown)
#			i (unknown)
#

$data modify storage mgs:lobby $(mode).winner set from storage mgs:temp _lv_draw[$(i)]

