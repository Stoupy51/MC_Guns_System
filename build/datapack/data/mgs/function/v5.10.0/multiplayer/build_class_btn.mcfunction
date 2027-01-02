
#> mgs:v5.10.0/multiplayer/build_class_btn
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/select_class with storage mgs:temp class_iter[0]
#			mgs:v5.10.0/multiplayer/build_class_btn with storage mgs:temp class_iter[0]
#
# @args		main_gun (unknown)
#			name (unknown)
#			lore (unknown)
#			main_name (unknown)
#			main_mag_count (unknown)
#			secondary_gun (unknown)
#			secondary_name (unknown)
#			secondary_mag_count (unknown)
#			equip_display (unknown)
#			perks_display (unknown)
#			trigger_value (unknown)
#

$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.cell.$(main_gun)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}," $(name)",{text:"",font:"mgs:backwards",extra:[" $(name)"]},{text:"#&*+-",font:"mgs:blanks"},{text:"#+",font:"mgs:blanks"}],tooltip:["",{text:"$(name)",color:"gold",bold:true},"\n",{text:"$(lore)",color:"gray"},"\n\n",{"translate":"mgs.picture.cell.$(main_gun)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{text:"  $(main_name)"},{text:"  x$(main_mag_count)",color:"gray"},"\n\n",{"translate":"mgs.picture.cell.$(secondary_gun)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{text:"  $(secondary_name)"},{text:"  x$(secondary_mag_count)",color:"gray"},"\n\n","💣 ",{text:"$(equip_display)",color:"aqua"}$(perks_display)],action:{type:"run_command",command:"/trigger mgs.player.config set $(trigger_value)"}}
$execute if score #class_trigger mgs.data matches $(trigger_value) run data modify storage mgs:temp dialog.actions[-1].label[-1] set value "  ✅"
$execute if score #class_trigger mgs.data matches $(trigger_value) run data modify storage mgs:temp dialog.body.contents set value [{translate:"mgs.your_class",fallback:"Your class:  ",color:"gray"},["",{"translate":"mgs.picture.$(main_gun)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{text:"  $(name)",color:"gold"}]]

data remove storage mgs:temp class_iter[0]
execute if data storage mgs:temp class_iter[0] run function mgs:v5.10.0/multiplayer/build_class_btn with storage mgs:temp class_iter[0]

