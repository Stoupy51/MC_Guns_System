
#> mgs:v5.4.5/stats/board/row_zb_map
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/stats/board/render_next with storage mgs:temp _lb_row
#
# @args		players (int)
#			rank (unknown)
#			value (unknown)
#			members (unknown)
#

$data modify storage mgs:temp _lb_lines append value ["",{text:"*+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"#$(rank)",color:"gold"}]},{text:"#$(rank)",color:"gold"},"   ",{translate:"mgs.round",fallback:"Round",color:"gray"},{text:"*+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"$(value)",color:"red"}]},{text:"$(value)",color:"red"},{text:"*+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"$(players)P",color:"gray"}]},{text:"$(players)P",color:"gray"},"   ",$(members),[{text:"",font:"mgs:backwards",extra:[$(members)]},{text:"+.",font:"mgs:blanks"},"\n"]]

