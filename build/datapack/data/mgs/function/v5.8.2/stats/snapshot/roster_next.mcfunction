
#> mgs:v5.8.2/stats/snapshot/roster_next
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/stats/zb/game_end
#			mgs:v5.8.2/stats/mp/game_end
#			mgs:v5.8.2/stats/mi/game_end
#			mgs:v5.8.2/stats/snapshot/roster_next
#

execute unless data storage mgs:temp _st_roster[0] run return 0

data modify storage mgs:temp _st_one set value {}
data modify storage mgs:temp _st_one.uuid set from storage mgs:temp _st_roster[0]
function mgs:v5.8.2/stats/snapshot/by_uuid with storage mgs:temp _st_one
function mgs:v5.8.2/stats/board/levels with storage mgs:temp _st_one

data remove storage mgs:temp _st_roster[0]
function mgs:v5.8.2/stats/snapshot/roster_next

