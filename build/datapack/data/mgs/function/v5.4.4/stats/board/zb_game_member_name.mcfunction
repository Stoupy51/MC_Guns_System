
#> mgs:v5.4.4/stats/board/zb_game_member_name
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/stats/board/zb_game_member with storage mgs:temp _lb_m
#
# @args		uuid (unknown)
#

$data modify storage mgs:temp _lb_m.name set from storage mgs:stats players."$(uuid)".name

