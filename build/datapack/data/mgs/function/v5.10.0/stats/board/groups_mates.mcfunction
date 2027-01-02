
#> mgs:v5.10.0/stats/board/groups_mates
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/groups_time with storage mgs:temp _lb.entry
#			mgs:v5.10.0/stats/board/groups_mates with storage mgs:temp _lb.entry
#
# @args		players (unknown)
#			value (unknown)
#

execute unless data storage mgs:temp _lb_walk[0] run return 0
execute store result score #lb_n mgs.data run data get storage mgs:temp _lb.entry.uuids
$execute if score #lb_n mgs.data matches $(players).. run return 0
data modify storage mgs:temp _lb_mate set from storage mgs:temp _lb_walk[0]
$execute unless data storage mgs:temp _lb_mate{value:$(value),players:$(players)} run return 0
function mgs:v5.10.0/stats/board/groups_player
function mgs:v5.10.0/stats/board/groups_mates with storage mgs:temp _lb.entry

