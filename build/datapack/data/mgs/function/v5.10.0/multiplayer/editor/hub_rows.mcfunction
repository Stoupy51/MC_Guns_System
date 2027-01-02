
#> mgs:v5.10.0/multiplayer/editor/hub_rows
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/hub with storage mgs:temp editor
#
# @args		primary_full (unknown)
#			primary_name (unknown)
#			primary_scope_name (unknown)
#			primary_camo_name (unknown)
#			primary_mag_count (unknown)
#			secondary_full (unknown)
#			secondary_name (unknown)
#			secondary_scope_name (unknown)
#			secondary_camo_name (unknown)
#			secondary_mag_count (unknown)
#			equip_slot1 (unknown)
#			equip_slot1_camo (unknown)
#			equip_slot1_name (unknown)
#			equip_slot2 (unknown)
#			equip_slot2_camo (unknown)
#			equip_slot2_name (unknown)
#			knife_camo (unknown)
#			knife_camo_name (unknown)
#

execute if data storage mgs:temp editor{primary:""} run data modify storage mgs:temp dialog.actions append value {label:["",{"text":"+ ","color":"dark_gray"},{"translate":"mgs.primary_weapon","fallback":"Primary weapon","color":"gray"}],tooltip:{"translate":"mgs.required","fallback":"Required","color":"gray"},action:{type:"run_command",command:"/trigger mgs.player.config set 104"}}
$execute unless data storage mgs:temp editor{primary:""} run data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.$(primary_full)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{"text":" $(primary_name)"}],tooltip:{"text":"$(primary_scope_name), $(primary_camo_name)\nClick to change","color":"gray"},action:{type:"run_command",command:"/trigger mgs.player.config set 104"}}
execute if data storage mgs:temp editor{primary:""} run data modify storage mgs:temp dialog.actions append value {label:{"translate":"mgs.magazines","fallback":"Magazines","color":"dark_gray"},tooltip:{"translate":"mgs.pick_the_gun_first","fallback":"Pick the gun first","color":"red"},action:{type:"run_command",command:"/trigger mgs.player.config set 103"}}
$execute unless data storage mgs:temp editor{primary:""} run data modify storage mgs:temp dialog.actions append value {label:["","📦 ",{"text":"Magazines: $(primary_mag_count)"}],tooltip:[{"text":"1 ","color":"gray"}, {"translate":"mgs.point_each","fallback":"point each"}],action:{type:"run_command",command:"/trigger mgs.player.config set 105"}}
execute if data storage mgs:temp editor{secondary:""} run data modify storage mgs:temp dialog.actions append value {label:["",{"text":"+ ","color":"dark_gray"},{"translate":"mgs.secondary_weapon","fallback":"Secondary weapon","color":"gray"}],tooltip:{"translate":"mgs.optional_2","fallback":"Optional","color":"gray"},action:{type:"run_command",command:"/trigger mgs.player.config set 106"}}
$execute unless data storage mgs:temp editor{secondary:""} run data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.$(secondary_full)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{"text":" $(secondary_name)"}],tooltip:{"text":"$(secondary_scope_name), $(secondary_camo_name)\nClick to change","color":"gray"},action:{type:"run_command",command:"/trigger mgs.player.config set 106"}}
execute if data storage mgs:temp editor{secondary:""} run data modify storage mgs:temp dialog.actions append value {label:{"translate":"mgs.magazines","fallback":"Magazines","color":"dark_gray"},tooltip:{"translate":"mgs.pick_the_gun_first","fallback":"Pick the gun first","color":"red"},action:{type:"run_command",command:"/trigger mgs.player.config set 103"}}
$execute unless data storage mgs:temp editor{secondary:""} run data modify storage mgs:temp dialog.actions append value {label:["","📦 ",{"text":"Magazines: $(secondary_mag_count)"}],tooltip:[{"text":"1 ","color":"gray"}, {"translate":"mgs.point_each","fallback":"point each"}],action:{type:"run_command",command:"/trigger mgs.player.config set 107"}}
execute if data storage mgs:temp editor{equip_slot1:""} run data modify storage mgs:temp dialog.actions append value {label:["",{"text":"+ ","color":"dark_gray"},[{"translate":"mgs.grenade","fallback":"Grenade","color":"gray"}, " 1"]],tooltip:[{"text":"1 ","color":"gray"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 108"}}
$execute unless data storage mgs:temp editor{equip_slot1:""} run data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.$(equip_slot1)$(equip_slot1_camo)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{"text":" $(equip_slot1_name)"}],tooltip:[{"text":"1 ","color":"gray"}, {"translate":"mgs.pointclick_to_change","fallback":"point\nClick to change"}],action:{type:"run_command",command:"/trigger mgs.player.config set 108"}}
execute if data storage mgs:temp editor{equip_slot2:""} run data modify storage mgs:temp dialog.actions append value {label:["",{"text":"+ ","color":"dark_gray"},[{"translate":"mgs.grenade","fallback":"Grenade","color":"gray"}, " 2"]],tooltip:[{"text":"1 ","color":"gray"}, {"translate":"mgs.point","fallback":"point"}],action:{type:"run_command",command:"/trigger mgs.player.config set 109"}}
$execute unless data storage mgs:temp editor{equip_slot2:""} run data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.$(equip_slot2)$(equip_slot2_camo)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},{"text":" $(equip_slot2_name)"}],tooltip:[{"text":"1 ","color":"gray"}, {"translate":"mgs.pointclick_to_change","fallback":"point\nClick to change"}],action:{type:"run_command",command:"/trigger mgs.player.config set 109"}}
$data modify storage mgs:temp dialog.actions append value {label:["",{"translate":"mgs.picture.combat_knife$(knife_camo)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},[{"text":" "}, {"translate":"mgs.knife","fallback":"Knife"}]],tooltip:{"text":"$(knife_camo_name) camo, free\nClick to change","color":"gray"},action:{type:"run_command",command:"/trigger mgs.player.config set 113"}}

