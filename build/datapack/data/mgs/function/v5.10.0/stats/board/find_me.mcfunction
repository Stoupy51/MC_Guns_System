
#> mgs:v5.10.0/stats/board/find_me
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/show
#			mgs:v5.10.0/stats/board/find_me
#

execute unless data storage mgs:temp _lb_walk[0] run return fail

# A game record lists its players; every other entry is one player's.
execute if data storage mgs:temp _lb_walk[0].uuids store success score #lb_diff mgs.data run function mgs:v5.10.0/stats/board/find_in_game with storage mgs:temp _lb_my
execute if data storage mgs:temp _lb_walk[0].uuids if score #lb_diff mgs.data matches 1 run return 1

execute if data storage mgs:temp _lb_walk[0].uuid run data modify storage mgs:temp _lb_cmp set from storage mgs:temp _lb_walk[0].uuid
execute if data storage mgs:temp _lb_walk[0].uuid store success score #lb_diff mgs.data run data modify storage mgs:temp _lb_cmp set from storage mgs:temp _lb_me
execute if data storage mgs:temp _lb_walk[0].uuid if score #lb_diff mgs.data matches 0 run return 1
scoreboard players add #lb_k mgs.data 1
data remove storage mgs:temp _lb_walk[0]
return run function mgs:v5.10.0/stats/board/find_me

