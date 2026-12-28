
#> mgs:v5.8.1/lobby/watch/recall
#
# @within	mgs:v5.8.1/dialog/close_then
#			mgs:v5.8.1/lobby/watch/stop with storage mgs:temp _home
#
# @args		id (unknown)
#

$data modify storage mgs:temp _home set from storage mgs:watch homes."$(id)"
$data remove storage mgs:watch homes."$(id)"

