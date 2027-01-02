
#> mgs:v5.10.0/stats/board/wall_names
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/render_next with storage mgs:temp _lb_row
#			mgs:v5.10.0/stats/board/wall_zb_map
#			mgs:v5.10.0/stats/board/wall_mi_map
#

data modify storage mgs:temp _lb_lines append from storage mgs:temp _lb_row.members[0]
data modify storage mgs:temp _lb_lines append from storage mgs:temp _lb_row.members[1]
data modify storage mgs:temp _lb_lines append from storage mgs:temp _lb_row.members[2]
execute unless data storage mgs:temp _lb_row.members[4] run return 0
execute store result score #lb_more mgs.data run data get storage mgs:temp _lb_row.players
execute store result storage mgs:temp _lb_row.more int 1 run scoreboard players remove #lb_more mgs.data 2
function mgs:v5.10.0/stats/board/wall_more with storage mgs:temp _lb_row

