
#> mgs:v5.8.2/lobby/vote/pick_winner
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/lobby/multiplayer/resolve with storage mgs:temp _lv_pick
#			mgs:v5.8.2/lobby/zombies/resolve with storage mgs:temp _lv_pick
#			mgs:v5.8.2/lobby/missions/resolve with storage mgs:temp _lv_pick
#
# @args		mode (string)
#			i (unknown)
#

$data modify storage mgs:lobby $(mode).winner set from storage mgs:lobby $(mode).options[$(i)]

