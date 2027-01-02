
#> mgs:v5.10.0/multiplayer/custom/card_base
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/card with storage mgs:temp _card
#
# @args		name (string)
#			main_gun (string)
#			main_gun_display (string)
#			primary_mag_count (int)
#			points_used (int)
#			likes (int)
#			favorites_count (int)
#			owner_name (string)
#			secondary_gun (string)
#			secondary_gun_display (string)
#			secondary_mag_count (int)
#			equip_slot1 (string)
#			equip_slot1_name (string)
#			equip_slot2 (string)
#			equip_slot2_name (string)
#

$data modify storage mgs:temp dialog set value {type:"minecraft:multi_action",title:{text:"$(name)",color:"gold",bold:true},body:[{type:"minecraft:plain_message",width:400,contents:["",{text:"",font:"mgs:blanks"},{"translate":"mgs.picture.cell.$(main_gun)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{text:"#*",font:"mgs:blanks"},{text:"$(main_gun_display)"},{text:"  x$(primary_mag_count)",color:"gray"},{text:"",font:"mgs:backwards",extra:[{text:"$(main_gun_display)"},{text:"  x$(primary_mag_count)",color:"gray"}]},{text:"#*-/",font:"mgs:blanks"}]},{type:"minecraft:plain_message",width:320,contents:["",{text:"$(points_used)/10 points",color:"gold"},{text:"   ♥ $(likes)",color:"red"},{text:"   ⭐ $(favorites_count)",color:"yellow"},{text:"   by $(owner_name)",color:"aqua"}]}],actions:[],columns:2,pause:false,after_action:"none",exit_action:{label:{translate:"mgs.back",fallback:"Back"},tooltip:{translate:"mgs.back_to_the_list",fallback:"Back to the list"},action:{type:"run_command",command:"/trigger mgs.player.config set 101"}}}
$execute unless data storage mgs:temp _card{secondary_gun:""} run data modify storage mgs:temp dialog.body[0].contents append value ["\n\n",{text:"",font:"mgs:blanks"},{"translate":"mgs.picture.cell.$(secondary_gun)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{text:"#*",font:"mgs:blanks"},{text:"$(secondary_gun_display)"},{text:"  x$(secondary_mag_count)",color:"gray"},{text:"",font:"mgs:backwards",extra:[{text:"$(secondary_gun_display)"},{text:"  x$(secondary_mag_count)",color:"gray"}]},{text:"#*-/",font:"mgs:blanks"}]
$execute unless data storage mgs:temp _card{equip_slot1:""} run data modify storage mgs:temp dialog.body[0].contents append value ["\n\n",{text:"#&*",font:"mgs:blanks"},{"translate":"mgs.picture.cell.$(equip_slot1)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{text:"!*+",font:"mgs:blanks"},{text:"$(equip_slot1_name)"},{text:"",font:"mgs:backwards",extra:[{text:"$(equip_slot1_name)"}]},{text:"#*-/",font:"mgs:blanks"}]
$execute unless data storage mgs:temp _card{equip_slot2:""} run data modify storage mgs:temp dialog.body[0].contents append value ["\n\n",{text:"#&*",font:"mgs:blanks"},{"translate":"mgs.picture.cell.$(equip_slot2)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{text:"!*+",font:"mgs:blanks"},{text:"$(equip_slot2_name)"},{text:"",font:"mgs:backwards",extra:[{text:"$(equip_slot2_name)"}]},{text:"#*-/",font:"mgs:blanks"}]

