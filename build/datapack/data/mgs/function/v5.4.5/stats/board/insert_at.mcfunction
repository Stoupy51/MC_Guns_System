
#> mgs:v5.4.5/stats/board/insert_at
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/stats/board/insert with storage mgs:temp _lb
#			mgs:v5.4.5/stats/board/insert_game with storage mgs:temp _lb
#
# @args		path (unknown)
#			k (unknown)
#

$data modify storage mgs:stats leaderboards.$(path) insert $(k) from storage mgs:temp _lb.entry

