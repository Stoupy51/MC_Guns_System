
#> mgs:v5.10.0/stats/board/wall_mi_map
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/render_next with storage mgs:temp _lb_row
#
# @args		players (int)
#			rank (unknown)
#			min (unknown)
#			pad (unknown)
#			sec (unknown)
#

$data modify storage mgs:temp _lb_lines append value ["",{text:"#+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"#$(rank)",color:"gold"}]},{text:"#$(rank)",color:"gold"},{text:"!#&",font:"mgs:blanks"},{text:"$(min):$(pad)$(sec)",color:"aqua"},{text:"",font:"mgs:backwards",extra:[{text:"$(min):$(pad)$(sec)",color:"aqua"}]},{text:".",font:"mgs:blanks"},{text:"#+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"$(players)P",color:"gray"}]},{text:"$(players)P",color:"gray"},{text:"*",font:"mgs:blanks"}]
function mgs:v5.10.0/stats/board/wall_names
data modify storage mgs:temp _lb_lines append value "\n"

