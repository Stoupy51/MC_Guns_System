
#> mgs:v5.10.0/stats/board/member_add
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/member with storage mgs:temp _lb_m
#
# @args		uuid (unknown)
#			name (unknown)
#

$data modify storage mgs:temp _lb.entry.uuids append value {u:$(uuid)}
execute if data storage mgs:temp _lb.entry.members[0] run data modify storage mgs:temp _lb.entry.members append value {text:", ",color:"gray"}
$data modify storage mgs:temp _lb.entry.members append value {text:"$(name)",color:"yellow"}

