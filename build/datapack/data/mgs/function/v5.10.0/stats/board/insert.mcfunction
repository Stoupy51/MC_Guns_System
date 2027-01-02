
#> mgs:v5.10.0/stats/board/insert
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/levels with storage mgs:temp _lb
#			mgs:v5.10.0/stats/board/time with storage mgs:temp _lb
#			mgs:v5.10.0/stats/board/zb_game_insert with storage mgs:temp _lb
#			mgs:v5.10.0/stats/board/mi_game_insert with storage mgs:temp _lb
#
# @args		path (string)
#			value (unknown)
#			match (unknown)
#

$scoreboard players set #lb_new mgs.data $(value)
$execute store success score #lb_has mgs.data store result score #lb_old mgs.data run data get storage mgs:stats leaderboards.$(path)[$(match)].value
execute if score #lb_has mgs.data matches 1 if score #lb_desc mgs.data matches 1 if score #lb_old mgs.data >= #lb_new mgs.data run return fail
execute if score #lb_has mgs.data matches 1 if score #lb_desc mgs.data matches 0 if score #lb_old mgs.data <= #lb_new mgs.data run return fail

$data remove storage mgs:stats leaderboards.$(path)[$(match)]
$execute unless data storage mgs:stats leaderboards.$(path) run data modify storage mgs:stats leaderboards.$(path) set value []
$data modify storage mgs:temp _lb_walk set from storage mgs:stats leaderboards.$(path)
scoreboard players set #lb_k mgs.data 0
function mgs:v5.10.0/stats/board/walk
execute store result storage mgs:temp _lb.k int 1 run scoreboard players get #lb_k mgs.data
function mgs:v5.10.0/stats/board/insert_at with storage mgs:temp _lb
scoreboard players add #lb_k mgs.data 1
return 1

