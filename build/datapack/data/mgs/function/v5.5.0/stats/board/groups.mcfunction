
#> mgs:v5.5.0/stats/board/groups
#
# @within	mgs:v5.5.0/load/confirm_load
#			mgs:v5.5.0/dialog/close_then
#

data modify storage mgs:stats best_per_group set value 1b
data modify storage mgs:temp _lb_maps set from storage mgs:maps zombies
function mgs:v5.5.0/stats/board/groups_next

