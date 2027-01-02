
#> mgs:v5.10.0/stats/board/groups_player
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/groups_time
#			mgs:v5.10.0/stats/board/groups_mates
#

data modify storage mgs:temp _lb_m set value {name:"?"}
data modify storage mgs:temp _lb_m.uuid set from storage mgs:temp _lb_walk[0].uuid
function mgs:v5.10.0/stats/board/member
data remove storage mgs:temp _lb_walk[0]

