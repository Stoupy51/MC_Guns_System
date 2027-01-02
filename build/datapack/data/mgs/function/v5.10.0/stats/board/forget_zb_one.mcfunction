
#> mgs:v5.10.0/stats/board/forget_zb_one
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/forget_zb_next with storage mgs:temp _fg
#
# @args		id (unknown)
#			uuid (unknown)
#

$data remove storage mgs:stats leaderboards.zb_map."$(id)".all[{players:1,uuids:[{u:$(uuid)}]}]
$data remove storage mgs:stats leaderboards.zb_map."$(id)"."1"[{players:1,uuids:[{u:$(uuid)}]}]

