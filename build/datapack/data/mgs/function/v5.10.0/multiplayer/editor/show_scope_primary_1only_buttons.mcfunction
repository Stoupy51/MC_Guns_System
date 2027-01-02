
#> mgs:v5.10.0/multiplayer/editor/show_scope_primary_1only_buttons
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/show_scope_primary_1only with storage mgs:temp editor
#
# @args		primary (unknown)
#

$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.iron_sights",fallback:"Iron Sights"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.iron_sights",fallback:"Iron Sights"}]},{text:"#&.",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 230"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)_1","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.pu_scope_4x",fallback:"PU Scope (4x)"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.pu_scope_4x",fallback:"PU Scope (4x)"}]},{text:"#&.",font:"mgs:blanks"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 231"}}
data modify storage mgs:temp dialog.actions[].width set value 200

