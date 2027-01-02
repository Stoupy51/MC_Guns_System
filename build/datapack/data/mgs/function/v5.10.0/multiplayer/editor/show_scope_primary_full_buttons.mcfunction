
#> mgs:v5.10.0/multiplayer/editor/show_scope_primary_full_buttons
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/show_scope_primary_full with storage mgs:temp editor
#
# @args		primary (unknown)
#

$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.iron_sights",fallback:"Iron Sights"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.iron_sights",fallback:"Iron Sights"}]},{text:"&*+-.",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 230"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)_1","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.holographic",fallback:"Holographic"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.holographic",fallback:"Holographic"}]},{text:"&*+-.",font:"mgs:blanks"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 231"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)_2","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.kobra",fallback:"Kobra"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.kobra",fallback:"Kobra"}]},{text:"&*+-.",font:"mgs:blanks"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 232"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)_3","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.acog_red_dot_3x_scope",fallback:"ACOG Red Dot (3x Scope)"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.acog_red_dot_3x_scope",fallback:"ACOG Red Dot (3x Scope)"}]},{text:"&*+-.",font:"mgs:blanks"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 233"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)_4","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.mk4_4x_scope",fallback:"Mk4 (4x Scope)"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.mk4_4x_scope",fallback:"Mk4 (4x Scope)"}]},{text:"&*+-.",font:"mgs:blanks"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 234"}}
data modify storage mgs:temp dialog.actions[].width set value 200

