
#> mgs:v5.4.4/stats/board/zb_game_insert
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/stats/board/zb_game with storage mgs:temp _lb
#
# @args		map_id (unknown)
#			n (unknown)
#

$data modify storage mgs:temp _lb.path set value 'zb_map."$(map_id)".all'
function mgs:v5.4.4/stats/board/insert_game with storage mgs:temp _lb

$data modify storage mgs:temp _lb.path set value 'zb_map."$(map_id)"."$(n)"'
function mgs:v5.4.4/stats/board/insert_game with storage mgs:temp _lb

execute if score #lb_k mgs.data matches 11.. run return 0
data modify storage mgs:temp _lb_say set value {}
data modify storage mgs:temp _lb_say.value set from storage mgs:temp _lb.entry.value
data modify storage mgs:temp _lb_say.players set from storage mgs:temp _lb.entry.players
execute store result storage mgs:temp _lb_say.rank int 1 run scoreboard players get #lb_k mgs.data
function mgs:v5.4.4/stats/board/zb_game_announce with storage mgs:temp _lb_say

