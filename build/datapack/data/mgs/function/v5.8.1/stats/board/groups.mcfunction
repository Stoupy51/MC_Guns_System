
#> mgs:v5.8.1/stats/board/groups
#
# @within	mgs:v5.8.1/load/confirm_load
#			mgs:v5.8.1/dialog/close_then
#

data modify storage mgs:stats best_per_group set value 2b
data modify storage mgs:temp _lb_maps set value []
data modify storage mgs:temp _lb_maps append from storage mgs:maps zombies[]
data modify storage mgs:temp _lb_maps append from storage mgs:maps missions[]
function mgs:v5.8.1/stats/board/groups_next

