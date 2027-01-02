
#> mgs:v5.10.0/multiplayer/marketplace/browse_fav_only
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

data modify storage mgs:temp dialog set value {type:"minecraft:multi_action",title:{translate:"mgs.marketplace",fallback:"Marketplace",color:"gold",bold:true},body:[{type:"minecraft:plain_message",width:300,contents:["",[{"text": "[", "color": "gray", "click_event": {"action": "run_command", "command": "/trigger mgs.player.config set 1600"}}, "All", "]"],"  ",[{"text": "[", "color": "gold", "click_event": {"action": "run_command", "command": "/trigger mgs.player.config set 1601"}}, "Favorites", "]"],"  ",[{"text": "[", "color": "gray", "click_event": {"action": "run_command", "command": "/trigger mgs.player.config set 1602"}}, "Best liked", "]"],"  ",[{"text": "[", "color": "green", "click_event": {"action": "run_command", "command": "/trigger mgs.player.config set 100"}}, "+ Create", "]"]]}],actions:[],columns:2,pause:false,after_action:"none",exit_action:{label:{translate:"mgs.back",fallback:"Back"},tooltip:{translate:"mgs.back_to_the_classes",fallback:"Back to the classes"},action:{type:"run_command",command:"/trigger mgs.player.config set 4"}}}
scoreboard players set #list_own mgs.data 0
scoreboard players set #list_favorites mgs.data 1
function mgs:v5.10.0/multiplayer/custom/list_rows

data modify storage mgs:temp dialog.actions append from storage mgs:temp _rows[{favorite:1b}]
data modify storage mgs:temp dialog.actions append from storage mgs:temp _rows[{favorite:0b}]
execute unless data storage mgs:temp dialog.actions[0] run data modify storage mgs:temp dialog.actions append value {label:[{text:"+ ",color:"green"}, {translate:"mgs.create_a_loadout",fallback:"Create a loadout"}],tooltip:{translate:"mgs.no_loadout_here_yet",fallback:"No loadout here yet"},action:{type:"run_command",command:"/trigger mgs.player.config set 100"}}
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

