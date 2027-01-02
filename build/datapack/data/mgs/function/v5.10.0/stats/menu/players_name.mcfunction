
#> mgs:v5.10.0/stats/menu/players_name
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/players_uuid with storage mgs:temp _sp
#
# @args		uuid (unknown)
#

$data modify storage mgs:temp _sp.name set from storage mgs:stats players."$(uuid)".name
$data modify storage mgs:temp _sp.mp set from storage mgs:stats players."$(uuid)".level.mp
$data modify storage mgs:temp _sp.zb set from storage mgs:stats players."$(uuid)".level.zb
function mgs:v5.10.0/stats/menu/players_index with storage mgs:temp _sp

