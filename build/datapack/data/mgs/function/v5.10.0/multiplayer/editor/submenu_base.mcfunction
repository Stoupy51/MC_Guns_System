
#> mgs:v5.10.0/multiplayer/editor/submenu_base
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/show_primary_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_secondary_pistol_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_secondary_overkill_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_scope_primary_full with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_scope_primary_no4 with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_scope_primary_1only with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_scope_secondary_4only with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_primary_camo_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_secondary_camo_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_equip1_camo_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_equip2_camo_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_knife_camo_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_primary_mags_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_secondary_mags_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_equip_slot1_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_equip_slot2_dialog with storage mgs:temp _dlg
#			mgs:v5.10.0/multiplayer/editor/show_perks_dialog with storage mgs:temp _dlg
#
# @args		title (unknown)
#			pips (unknown)
#			pts (unknown)
#			hint (unknown)
#			columns (unknown)
#

$data modify storage mgs:temp dialog set value {type:"minecraft:multi_action",title:$(title),body:[{type:"minecraft:plain_message",contents:["",{"text":"$(pips)","font":"mgs:icons","shadow_color":[0,0,0,0]},"  ",{"text":"$(pts)","color":"gold","bold":true},[{"text":"/10 ","color":"gray"}, {"translate":"mgs.points_left","fallback":"points left"}]]},{type:"minecraft:plain_message",width:300,contents:$(hint)}],actions:[],columns:$(columns),pause:false,after_action:"none",exit_action:{label:{translate:"mgs.back",fallback:"Back"},action:{type:"run_command",command:"/trigger mgs.player.config set 103"}}}

