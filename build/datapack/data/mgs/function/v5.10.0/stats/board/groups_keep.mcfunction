
#> mgs:v5.10.0/stats/board/groups_keep
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/groups_game with storage mgs:temp _lb
#
# @args		path (unknown)
#			match (unknown)
#

$execute unless data storage mgs:stats leaderboards.$(path)[$(match)] run data modify storage mgs:stats leaderboards.$(path) append from storage mgs:temp _lb_walk[0]

