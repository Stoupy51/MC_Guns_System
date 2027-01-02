
#> mgs:v5.10.0/multiplayer/my_loadouts/browse
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#			mgs:v5.10.0/multiplayer/editor/save
#			mgs:v5.10.0/multiplayer/custom/delete
#

data modify storage mgs:temp dialog set value {type:"minecraft:multi_action",title:{translate:"mgs.my_loadouts",fallback:"My Loadouts",color:"gold",bold:true},body:[{type:"minecraft:plain_message",width:300,contents:["",[{"text": "[", "color": "gold", "click_event": {"action": "run_command", "command": "/trigger mgs.player.config set 102"}}, "All", "]"],"  ",[{"text": "[", "color": "gray", "click_event": {"action": "run_command", "command": "/trigger mgs.player.config set 1603"}}, "Favorites", "]"],"  ",[{"text": "[", "color": "green", "click_event": {"action": "run_command", "command": "/trigger mgs.player.config set 100"}}, "+ Create", "]"]]}],actions:[],columns:2,pause:false,after_action:"none",exit_action:{label:{translate:"mgs.back",fallback:"Back"},tooltip:{translate:"mgs.back_to_the_classes",fallback:"Back to the classes"},action:{type:"run_command",command:"/trigger mgs.player.config set 4"}}}
scoreboard players set #list_own mgs.data 1
scoreboard players set #list_favorites mgs.data 0
function mgs:v5.10.0/multiplayer/custom/list_rows

data modify storage mgs:temp dialog.actions append from storage mgs:temp _rows[{favorite:1b}]
data modify storage mgs:temp dialog.actions append from storage mgs:temp _rows[{favorite:0b}]
execute unless data storage mgs:temp dialog.actions[0] run data modify storage mgs:temp dialog.actions append value {label:[{text:"+ ",color:"green"}, {translate:"mgs.create_a_loadout",fallback:"Create a loadout"}],tooltip:{translate:"mgs.no_loadout_here_yet",fallback:"No loadout here yet"},action:{type:"run_command",command:"/trigger mgs.player.config set 100"}}
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

