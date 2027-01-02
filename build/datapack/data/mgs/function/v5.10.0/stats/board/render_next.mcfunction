
#> mgs:v5.10.0/stats/board/render_next
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/render {kind:"$(kind)"}
#			mgs:v5.10.0/stats/board/render_next {kind:"$(kind)"}
#
# @args		kind (string)
#

execute unless data storage mgs:temp _lb_walk[0] run return 0
execute if score #lb_k mgs.data matches 10.. run return 0

scoreboard players add #lb_k mgs.data 1
data modify storage mgs:temp _lb_row set value {players:1}
data modify storage mgs:temp _lb_row merge from storage mgs:temp _lb_walk[0]
execute store result storage mgs:temp _lb_row.rank int 1 run scoreboard players get #lb_k mgs.data
execute store result score #lb_v mgs.data run data get storage mgs:temp _lb_row.value 0.05
execute store result storage mgs:temp _lb_row.min int 1 run scoreboard players operation #lb_v mgs.data /= #60 mgs.data
execute store result score #lb_v mgs.data run data get storage mgs:temp _lb_row.value 0.05
execute store result score #lb_s mgs.data run scoreboard players operation #lb_v mgs.data %= #60 mgs.data
data modify storage mgs:temp _lb_row.pad set value ""
execute if score #lb_s mgs.data matches ..9 run data modify storage mgs:temp _lb_row.pad set value "0"
execute store result storage mgs:temp _lb_row.sec int 1 run scoreboard players get #lb_s mgs.data
execute if data storage mgs:temp _lb_row.uuid run function mgs:v5.10.0/stats/board/row_player with storage mgs:temp _lb_row
$execute if score #lb_wall mgs.data matches 1 run function mgs:v5.10.0/stats/board/wall_$(kind) with storage mgs:temp _lb_row
$execute unless score #lb_wall mgs.data matches 1 run function mgs:v5.10.0/stats/board/row_$(kind) with storage mgs:temp _lb_row

data remove storage mgs:temp _lb_walk[0]
$function mgs:v5.10.0/stats/board/render_next {kind:"$(kind)"}

