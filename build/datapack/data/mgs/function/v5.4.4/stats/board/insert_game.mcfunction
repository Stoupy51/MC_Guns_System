
#> mgs:v5.4.4/stats/board/insert_game
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/stats/board/zb_game_insert with storage mgs:temp _lb
#
# @args		path (unknown)
#

scoreboard players set #lb_desc mgs.data 1
execute store result score #lb_new mgs.data run data get storage mgs:temp _lb.entry.value
$execute unless data storage mgs:stats leaderboards.$(path) run data modify storage mgs:stats leaderboards.$(path) set value []
$data modify storage mgs:temp _lb_walk set from storage mgs:stats leaderboards.$(path)
scoreboard players set #lb_k mgs.data 0
function mgs:v5.4.4/stats/board/walk
execute store result storage mgs:temp _lb.k int 1 run scoreboard players get #lb_k mgs.data
function mgs:v5.4.4/stats/board/insert_at with storage mgs:temp _lb
scoreboard players add #lb_k mgs.data 1
$data remove storage mgs:stats leaderboards.$(path)[100]

