
#> mgs:v5.5.0/stats/board/groups_board
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/stats/board/groups_map {path:'zb_map."$(id)"."all"'}
#			mgs:v5.5.0/stats/board/groups_map {path:'zb_map."$(id)"."1"'}
#			mgs:v5.5.0/stats/board/groups_map {path:'zb_map."$(id)"."2"'}
#			mgs:v5.5.0/stats/board/groups_map {path:'zb_map."$(id)"."3"'}
#			mgs:v5.5.0/stats/board/groups_map {path:'zb_map."$(id)"."4"'}
#			mgs:v5.5.0/stats/board/groups_map {path:'zb_map."$(id)"."5"'}
#			mgs:v5.5.0/stats/board/groups_map {path:'zb_map."$(id)"."6"'}
#			mgs:v5.5.0/stats/board/groups_map {path:'zb_map."$(id)"."7"'}
#
# @args		path (string)
#

$execute unless data storage mgs:stats leaderboards.$(path) run return 0
$data modify storage mgs:temp _lb set value {path:'$(path)'}
$data modify storage mgs:temp _lb_walk set from storage mgs:stats leaderboards.$(path)
$data modify storage mgs:stats leaderboards.$(path) set value []
function mgs:v5.5.0/stats/board/groups_game

