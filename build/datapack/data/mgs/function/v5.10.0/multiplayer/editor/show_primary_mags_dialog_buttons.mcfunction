
#> mgs:v5.10.0/multiplayer/editor/show_primary_mags_dialog_buttons
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/show_primary_mags_dialog with storage mgs:temp editor
#

data modify storage mgs:temp dialog.actions append value {label:["",{"text":"A","font":"mgs:icons","shadow_color":[0,0,0,0]},{"text":" x1"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.points","fallback":"points"}],action:{type:"run_command",command:"/trigger mgs.player.config set 391"}}
data modify storage mgs:temp dialog.actions append value {label:["",{"text":"AA","font":"mgs:icons","shadow_color":[0,0,0,0]},{"text":" x2"}],tooltip:[{"text":"2 ","color":"gold"}, {"translate":"mgs.points","fallback":"points"}],action:{type:"run_command",command:"/trigger mgs.player.config set 392"}}
data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.aaa","fallback":"AAA","font":"mgs:icons","shadow_color":[0,0,0,0]},{"text":" x3"}],tooltip:[{"text":"3 ","color":"gold"}, {"translate":"mgs.points","fallback":"points"}],action:{type:"run_command",command:"/trigger mgs.player.config set 393"}}
data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.aaaa","fallback":"AAAA","font":"mgs:icons","shadow_color":[0,0,0,0]},{"text":" x4"}],tooltip:[{"text":"4 ","color":"gold"}, {"translate":"mgs.points","fallback":"points"}],action:{type:"run_command",command:"/trigger mgs.player.config set 394"}}
data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.aaaaa","fallback":"AAAAA","font":"mgs:icons","shadow_color":[0,0,0,0]},{"text":" x5"}],tooltip:[{"text":"5 ","color":"gold"}, {"translate":"mgs.points","fallback":"points"}],action:{type:"run_command",command:"/trigger mgs.player.config set 395"}}
data modify storage mgs:temp dialog.actions[].width set value 150

