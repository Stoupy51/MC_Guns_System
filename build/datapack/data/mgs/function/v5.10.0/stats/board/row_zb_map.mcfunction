
#> mgs:v5.10.0/stats/board/row_zb_map
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/render_next with storage mgs:temp _lb_row
#
# @args		players (int)
#			rank (unknown)
#			value (unknown)
#			members (unknown)
#

$data modify storage mgs:temp _lb_lines append value ["",{text:"#$(rank)  ",color:"gold"},{text:"Round $(value)",color:"red"},{text:"  /  $(players)P",color:"gray"},"\n",$(members),"\n\n"]

