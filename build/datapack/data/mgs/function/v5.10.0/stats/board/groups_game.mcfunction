
#> mgs:v5.10.0/stats/board/groups_game
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/groups_board
#			mgs:v5.10.0/stats/board/groups_game
#

execute unless data storage mgs:temp _lb_walk[0] run return 0
data modify storage mgs:temp _lb.match.players set from storage mgs:temp _lb_walk[0].players
data modify storage mgs:temp _lb.match.uuids set from storage mgs:temp _lb_walk[0].uuids
function mgs:v5.10.0/stats/board/groups_keep with storage mgs:temp _lb
data remove storage mgs:temp _lb_walk[0]
function mgs:v5.10.0/stats/board/groups_game

