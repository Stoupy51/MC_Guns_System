
#> mgs:v5.10.0/stats/board/groups_next
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/groups
#			mgs:v5.10.0/stats/board/groups_next
#

execute unless data storage mgs:temp _lb_maps[0] run return 0
function mgs:v5.10.0/stats/board/groups_map with storage mgs:temp _lb_maps[0]
data remove storage mgs:temp _lb_maps[0]
function mgs:v5.10.0/stats/board/groups_next

