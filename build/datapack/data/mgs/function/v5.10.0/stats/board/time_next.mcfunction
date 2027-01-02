
#> mgs:v5.10.0/stats/board/time_next
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/time_all
#			mgs:v5.10.0/stats/board/time_next
#

execute unless data storage mgs:temp _lb_known[0] run return 0
data modify storage mgs:temp _lb_one.uuid set from storage mgs:temp _lb_known[0]
function mgs:v5.10.0/stats/board/time with storage mgs:temp _lb_one
data remove storage mgs:temp _lb_known[0]
function mgs:v5.10.0/stats/board/time_next

