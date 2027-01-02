
#> mgs:v5.10.0/multiplayer/editor/show_scope_secondary_4only_buttons
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/show_scope_secondary_4only with storage mgs:temp editor
#
# @args		secondary (unknown)
#

$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(secondary)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.iron_sights",fallback:"Iron Sights"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.iron_sights",fallback:"Iron Sights"}]},{text:"!#*.",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 260"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(secondary)_4","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.mk4_4x_scope",fallback:"Mk4 (4x Scope)"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.mk4_4x_scope",fallback:"Mk4 (4x Scope)"}]},{text:"!#*.",font:"mgs:blanks"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 264"}}
data modify storage mgs:temp dialog.actions[].width set value 200

