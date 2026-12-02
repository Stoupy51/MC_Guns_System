
#> mgs:v5.4.4/stats/board/zb_game_member_add
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/stats/board/zb_game_member with storage mgs:temp _lb_m
#
# @args		uuid (unknown)
#			name (unknown)
#

$data modify storage mgs:temp _lb.entry.uuids append value {u:$(uuid)}
execute if data storage mgs:temp _lb.entry.members[0] run data modify storage mgs:temp _lb.entry.members append value {text:", ",color:"gray"}
$data modify storage mgs:temp _lb.entry.members append value {text:"$(name)",color:"yellow"}

