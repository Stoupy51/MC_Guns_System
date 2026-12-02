
#> mgs:v5.4.4/stats/board/find_in_game
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/stats/board/find_me with storage mgs:temp _lb_my
#
# @args		u (unknown)
#

$execute if data storage mgs:temp _lb_walk[0].uuids[{u:$(u)}] run return 1
return fail

