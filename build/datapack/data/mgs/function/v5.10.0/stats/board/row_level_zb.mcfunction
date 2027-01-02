
#> mgs:v5.10.0/stats/board/row_level_zb
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/render_next with storage mgs:temp _lb_row
#
# @args		rank (unknown)
#			lzb (unknown)
#			name (unknown)
#

$data modify storage mgs:temp _lb_lines append value ["",{text:"#+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"#$(rank)",color:"gold"}]},{text:"#$(rank)",color:"gold"},{text:"#&",font:"mgs:blanks"},{translate:"mgs.level_2",fallback:"Level",color:"gray"},{text:"&+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"$(lzb)",color:"aqua"}]},{text:"$(lzb)",color:"aqua"},{text:"#&",font:"mgs:blanks"},{text:"$(name)",color:"yellow"},[{text:"",font:"mgs:backwards",extra:[{text:"$(name)",color:"yellow"}]},{text:"+.",font:"mgs:blanks"},"\n"]]

