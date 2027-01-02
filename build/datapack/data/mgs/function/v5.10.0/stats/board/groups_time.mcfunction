
#> mgs:v5.10.0/stats/board/groups_time
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/groups_times {id:"$(id)"}
#			mgs:v5.10.0/stats/board/groups_time {id:"$(id)"}
#
# @args		id (string)
#

execute unless data storage mgs:temp _lb_walk[0] run return 0
data modify storage mgs:temp _lb set value {entry:{players:1,members:[],uuids:[]}}
data modify storage mgs:temp _lb.entry.value set from storage mgs:temp _lb_walk[0].value
data modify storage mgs:temp _lb.entry.players set from storage mgs:temp _lb_walk[0].players
function mgs:v5.10.0/stats/board/groups_player
function mgs:v5.10.0/stats/board/groups_mates with storage mgs:temp _lb.entry
$data modify storage mgs:stats leaderboards.mi_map."$(id)" append from storage mgs:temp _lb.entry
$function mgs:v5.10.0/stats/board/groups_time {id:"$(id)"}

