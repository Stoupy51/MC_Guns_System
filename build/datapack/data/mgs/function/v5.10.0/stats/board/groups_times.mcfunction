
#> mgs:v5.10.0/stats/board/groups_times
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/groups_map {id:"$(id)"}
#
# @args		id (string)
#

$execute unless data storage mgs:stats leaderboards.mi_map."$(id)"[0].uuid run return 0
$data modify storage mgs:temp _lb_walk set from storage mgs:stats leaderboards.mi_map."$(id)"
$data modify storage mgs:stats leaderboards.mi_map."$(id)" set value []
$function mgs:v5.10.0/stats/board/groups_time {id:"$(id)"}

