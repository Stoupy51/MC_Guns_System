
#> mgs:v5.10.0/zombies/whos_who/load_snapshot
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/whos_who/recover with storage mgs:temp _ww_id
#
# @args		id (unknown)
#

$data modify storage mgs:temp _restore.items set from storage mgs:zombies ww_inv."$(id)"
$data remove storage mgs:zombies ww_inv."$(id)"

