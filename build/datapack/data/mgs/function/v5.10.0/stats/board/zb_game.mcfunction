
#> mgs:v5.10.0/stats/board/zb_game
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/zb/game_end
#

execute unless score #final_round mgs.data matches 1.. run return 0

data modify storage mgs:temp _lb set value {entry:{members:[],uuids:[]},dimension:"minecraft:overworld"}
data modify storage mgs:temp _lb.map_id set from storage mgs:zombies game.map_id
function mgs:v5.10.0/stats/board/zb_game_dimension with storage mgs:temp _lb
function mgs:v5.10.0/stats/board/zb_game_present with storage mgs:temp _lb

execute store result score #lb_n mgs.data run data get storage mgs:temp _lb.entry.uuids
execute unless score #lb_n mgs.data matches 1.. run return 0
execute store result storage mgs:temp _lb.value int 1 store result storage mgs:temp _lb.entry.value int 1 run scoreboard players get #final_round mgs.data
execute store result storage mgs:temp _lb.match.players int 1 store result storage mgs:temp _lb.entry.players int 1 run scoreboard players get #lb_n mgs.data
data modify storage mgs:temp _lb.match.uuids set from storage mgs:temp _lb.entry.uuids
scoreboard players set #lb_desc mgs.data 1
execute store result storage mgs:temp _lb.n int 1 run scoreboard players get #lb_n mgs.data
function mgs:v5.10.0/stats/board/zb_game_insert with storage mgs:temp _lb

