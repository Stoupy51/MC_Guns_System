
#> mgs:v5.10.0/multiplayer/editor/show_equip2_camo_dialog_buttons
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/show_equip2_camo_dialog with storage mgs:temp editor
#
# @args		equip_slot2 (unknown)
#

$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(equip_slot2)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.default",fallback:"Default"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.default",fallback:"Default"}]},{text:"!&*+-",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 510"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(equip_slot2)_autumn","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.autumn",fallback:"Autumn"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.autumn",fallback:"Autumn"}]},{text:"!&*+-",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 511"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(equip_slot2)_galaxy","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.galaxy",fallback:"Galaxy"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.galaxy",fallback:"Galaxy"}]},{text:"!&*+-",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 512"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(equip_slot2)_gold","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.gold",fallback:"Gold"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.gold",fallback:"Gold"}]},{text:"!&*+-",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 513"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(equip_slot2)_red_polymer_stripes","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.red_polymer",fallback:"Red Polymer"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.red_polymer",fallback:"Red Polymer"}]},{text:"!&*+-",font:"mgs:blanks"}],tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 514"}}
data modify storage mgs:temp dialog.actions[].width set value 150

