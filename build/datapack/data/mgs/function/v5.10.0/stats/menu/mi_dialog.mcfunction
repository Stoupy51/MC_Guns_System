
#> mgs:v5.10.0/stats/menu/mi_dialog
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/mi with storage mgs:temp _sv.d
#
# @args		games (int)
#			kills (int)
#			completed (int)
#			deaths (int)
#			time (int)
#			headshots (int)
#			shots (int)
#			hits (int)
#			i (unknown)
#			name (unknown)
#			games_pad (unknown)
#			kills_pad (unknown)
#			completed_pad (unknown)
#			deaths_pad (unknown)
#			time_pad (unknown)
#			kd_pad (unknown)
#			kd (unknown)
#			headshots_pad (unknown)
#			accuracy_pad (unknown)
#			accuracy (unknown)
#			shots_pad (unknown)
#			hits_pad (unknown)
#

$scoreboard players set #st_t mgs.data $(i)
scoreboard players operation #st_t mgs.data *= #4 mgs.data
scoreboard players add #st_t mgs.data 99999
execute store result storage mgs:temp _sv.t.trigger_zb int 1 run scoreboard players add #st_t mgs.data 1
execute store result storage mgs:temp _sv.t.trigger_mp int 1 run scoreboard players add #st_t mgs.data 1
execute store result storage mgs:temp _sv.t.trigger_mi int 1 run scoreboard players add #st_t mgs.data 1
$data modify storage mgs:temp dialog set value {type:"minecraft:notice",title:["",{text:"$(name)",color:"gold",bold:true},[{text:" - ",color:"yellow"}, {translate:"mgs.missions",fallback:"Missions"}]],body:[{type:"minecraft:plain_message",width:400,contents:["","🎯 ",{translate:"mgs.missions",fallback:"Missions",color:"gold",bold:true},{text:"#*-.",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},"⚔ ",{translate:"mgs.combat",fallback:"Combat",color:"gold",bold:true},{text:"#+-.",font:"mgs:blanks"},"\n",{translate:"mgs.missions_played",fallback:"Missions played",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:".................$(games_pad) ",color:"dark_gray"},"$(games)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.kills",fallback:"Kills",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..............................................$(kills_pad) ",color:"dark_gray"},"$(kills)","\n",{translate:"mgs.completed",fallback:"Completed",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"...............................$(completed_pad) ",color:"dark_gray"},"$(completed)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.deaths",fallback:"Deaths",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".......................................$(deaths_pad) ",color:"dark_gray"},"$(deaths)","\n",{translate:"mgs.time_played",fallback:"Time played",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"............................$(time_pad) ",color:"dark_gray"},"$(time)",{text:"*+",font:"mgs:blanks"},{text:"K/D",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".................................................$(kd_pad) ",color:"dark_gray"},"$(kd)","\n",{text:"*-/",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},{translate:"mgs.headshots",fallback:"Headshots",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..............................$(headshots_pad) ",color:"dark_gray"},"$(headshots)","\n",{text:"*-/",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},{translate:"mgs.accuracy",fallback:"Accuracy",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..................................$(accuracy_pad) ",color:"dark_gray"},"$(accuracy)","\n",{text:"*-/",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},{translate:"mgs.bullets_fired",fallback:"Bullets fired",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"........................$(shots_pad) ",color:"dark_gray"},"$(shots)","\n",{text:"*-/",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},{translate:"mgs.targets_hit",fallback:"Targets hit",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"............................$(hits_pad) ",color:"dark_gray"},"$(hits)"]}],pause:false,after_action:"none",action:{"label": {"translate": "gui.done"}, "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1640"}}}
function mgs:v5.10.0/stats/menu/mi_tabs with storage mgs:temp _sv.t
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

