
#> mgs:v5.10.0/stats/menu/players_button_reset
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/players_index with storage mgs:temp _sp
#
# @args		name (unknown)
#			mp (unknown)
#			zb (unknown)
#			hours (unknown)
#			minutes (unknown)
#			i (unknown)
#

$data modify storage mgs:temp dialog.actions append value {width:156,label:["",{text:"$(name)",color:"yellow"},"  ⚔",{text:"$(mp)",color:"gold"}," 🧟",{text:"$(zb)",color:"green"}],tooltip:["",{translate:"mgs.time_played",fallback:"Time played",color:"gray"},": ",{text:"$(hours)h $(minutes)m",color:"white"}],action:{type:"run_command",command:"/function mgs:v5.10.0/stats/admin/reset {i:$(i)}"}}

