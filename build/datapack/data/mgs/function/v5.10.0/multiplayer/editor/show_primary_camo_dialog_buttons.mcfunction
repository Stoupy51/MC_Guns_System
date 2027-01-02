
#> mgs:v5.10.0/multiplayer/editor/show_primary_camo_dialog_buttons
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/show_primary_camo_dialog with storage mgs:temp editor
#
# @args		primary (unknown)
#			primary_scope (unknown)
#

$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)$(primary_scope)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.default",fallback:"Default"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.default",fallback:"Default"}]},{text:"!&*+-",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 480"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)$(primary_scope)_autumn","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.autumn",fallback:"Autumn"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.autumn",fallback:"Autumn"}]},{text:"!&*+-",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 481"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)$(primary_scope)_galaxy","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.galaxy",fallback:"Galaxy"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.galaxy",fallback:"Galaxy"}]},{text:"!&*+-",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 482"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)$(primary_scope)_gold","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.gold",fallback:"Gold"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.gold",fallback:"Gold"}]},{text:"!&*+-",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 483"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(primary)$(primary_scope)_red_polymer_stripes","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.red_polymer",fallback:"Red Polymer"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.red_polymer",fallback:"Red Polymer"}]},{text:"!&*+-",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 484"}}
data modify storage mgs:temp dialog.actions[].width set value 150

