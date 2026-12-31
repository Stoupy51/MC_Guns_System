
#> mgs:v5.8.2/lobby/practice/skin
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/lobby/practice/dummy with storage mgs:temp range
#
# @args		index (unknown)
#

$data modify storage mgs:temp range.profile.id set from storage mgs:stats known[$(index)]
data modify entity @s profile set from storage mgs:temp range.profile

