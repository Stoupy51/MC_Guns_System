
#> mgs:v5.8.2/lobby/watch/remember_as
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/lobby/watch/remember with storage mgs:temp _home
#
# @args		id (unknown)
#

$data modify storage mgs:watch homes."$(id)" set from storage mgs:temp _home

