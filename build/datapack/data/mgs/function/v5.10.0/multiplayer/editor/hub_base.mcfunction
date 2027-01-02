
#> mgs:v5.10.0/multiplayer/editor/hub_base
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/hub with storage mgs:temp _dlg
#
# @args		pips (unknown)
#			pts (unknown)
#

$data modify storage mgs:temp dialog set value {type:"minecraft:multi_action",title:{translate:"mgs.loadout_editor",fallback:"Loadout Editor",color:"gold",bold:true},body:[{type:"minecraft:plain_message",contents:["",{"text":"$(pips)","font":"mgs:icons","shadow_color":[0,0,0,0]},"  ",{"text":"$(pts)","color":"gold","bold":true},[{"text":"/10 ","color":"gray"}, {"translate":"mgs.points_left","fallback":"points left"}]]}],actions:[],columns:2,pause:false,after_action:"none",exit_action:{label:{translate:"mgs.cancel",fallback:"Cancel"},action:{type:"run_command",command:"/trigger mgs.player.config set 4"}}}

