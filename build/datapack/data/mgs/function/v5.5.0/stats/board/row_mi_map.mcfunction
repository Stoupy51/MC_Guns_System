
#> mgs:v5.5.0/stats/board/row_mi_map
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/stats/board/render_next with storage mgs:temp _lb_row
#
# @args		players (int)
#			rank (unknown)
#			min (unknown)
#			pad (unknown)
#			sec (unknown)
#			members (unknown)
#

$data modify storage mgs:temp _lb_lines append value ["",{text:"#+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"#$(rank)",color:"gold"}]},{text:"#$(rank)",color:"gold"},{text:"#&",font:"mgs:blanks"},{text:"#*+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"$(min):$(pad)$(sec)",color:"aqua"}]},{text:"$(min):$(pad)$(sec)",color:"aqua"},{text:"#+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"$(players)P",color:"gray"}]},{text:"$(players)P",color:"gray"},{text:"#&",font:"mgs:blanks"},$(members),[{text:"",font:"mgs:backwards",extra:[$(members)]},{text:"+.",font:"mgs:blanks"},"\n"]]

