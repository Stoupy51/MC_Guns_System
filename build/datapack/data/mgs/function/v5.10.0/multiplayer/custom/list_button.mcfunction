
#> mgs:v5.10.0/multiplayer/custom/list_button
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/list_row with storage mgs:temp _card
#
# @args		main_gun (unknown)
#			name (unknown)
#			owner_name (unknown)
#			points_used (unknown)
#			likes (unknown)
#			favorites_count (unknown)
#			id4 (unknown)
#

$data modify storage mgs:temp _rows append value {label:["",{"translate":"mgs.picture.cell.$(main_gun)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," $(name)",{text:"",font:"mgs:backwards",extra:[" $(name)"]},{text:"#&*+-.",font:"mgs:blanks"},{text:"#&*",font:"mgs:blanks"},{text:"#&*",font:"mgs:blanks"}],tooltip:["",{text:"by $(owner_name)",color:"aqua"},"\n",{text:"$(points_used)/10 points",color:"gold"},{text:"   ♥ $(likes)",color:"red"},{text:"   ⭐ $(favorites_count)",color:"yellow"},"\n",{translate:"mgs.click_to_open",fallback:"Click to open",color:"gray"}],action:{type:"run_command",command:"/trigger mgs.player.config set 8$(id4)"},width:230,favorite:0b,likes:$(likes)}

