
#> mgs:v5.10.0/stats/board/row_mi_map
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/render_next with storage mgs:temp _lb_row
#
# @args		players (int)
#			rank (unknown)
#			min (unknown)
#			pad (unknown)
#			sec (unknown)
#			members (unknown)
#

$data modify storage mgs:temp _lb_lines append value ["",{text:"#$(rank)  ",color:"gold"},{text:"$(min):$(pad)$(sec)",color:"aqua"},{text:"  /  $(players)P",color:"gray"},"\n",$(members),"\n\n"]

