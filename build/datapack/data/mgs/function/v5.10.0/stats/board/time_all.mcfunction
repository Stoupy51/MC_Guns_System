
#> mgs:v5.10.0/stats/board/time_all
#
# @within	mgs:v5.10.0/load/confirm_load
#			mgs:v5.10.0/dialog/close_then
#

data modify storage mgs:temp _lb_known set value []
data modify storage mgs:temp _lb_known append from storage mgs:stats known[]
function mgs:v5.10.0/stats/board/time_next

