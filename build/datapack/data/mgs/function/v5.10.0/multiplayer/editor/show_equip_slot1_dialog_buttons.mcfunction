
#> mgs:v5.10.0/multiplayer/editor/show_equip_slot1_dialog_buttons
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/show_equip_slot1_dialog with storage mgs:temp editor
#

data modify storage mgs:temp dialog.actions append value {label:{"translate":"mgs.none","fallback":"None"},tooltip:{"translate":"mgs.free","fallback":"Free"},action:{type:"run_command",command:"/trigger mgs.player.config set 460"}}
data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.frag_grenade","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.frag_grenade",fallback:"Frag Grenade"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.frag_grenade",fallback:"Frag Grenade"}]},{text:"#&.",font:"mgs:blanks"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 461"}}
data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.semtex","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.semtex",fallback:"Semtex"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.semtex",fallback:"Semtex"}]},{text:"#&.",font:"mgs:blanks"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 462"}}
data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.flash_grenade","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.flash",fallback:"Flash"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.flash",fallback:"Flash"}]},{text:"#&.",font:"mgs:blanks"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 463"}}
data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.smoke_grenade","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," ",{translate:"mgs.smoke",fallback:"Smoke"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.smoke",fallback:"Smoke"}]},{text:"#&.",font:"mgs:blanks"}],tooltip:[{"text":"1 ","color":"gold"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 464"}}
data modify storage mgs:temp dialog.actions[].width set value 150

