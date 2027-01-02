
#> mgs:v5.10.0/multiplayer/editor/hub
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#			mgs:v5.10.0/multiplayer/editor/start
#			mgs:v5.10.0/multiplayer/editor/pick_primary
#			mgs:v5.10.0/multiplayer/editor/pick_secondary
#			mgs:v5.10.0/multiplayer/editor/pick_overkill_secondary
#			mgs:v5.10.0/multiplayer/editor/remove_primary
#			mgs:v5.10.0/multiplayer/editor/remove_secondary
#			mgs:v5.10.0/multiplayer/editor/pick_primary_camo
#			mgs:v5.10.0/multiplayer/editor/pick_secondary_camo
#			mgs:v5.10.0/multiplayer/editor/pick_equip1_camo
#			mgs:v5.10.0/multiplayer/editor/pick_equip2_camo
#			mgs:v5.10.0/multiplayer/editor/pick_knife_camo
#			mgs:v5.10.0/multiplayer/editor/show_primary_mags_dialog
#			mgs:v5.10.0/multiplayer/editor/pick_primary_mags
#			mgs:v5.10.0/multiplayer/editor/show_secondary_mags_dialog
#			mgs:v5.10.0/multiplayer/editor/pick_secondary_mags
#			mgs:v5.10.0/multiplayer/editor/pick_equip_slot1
#			mgs:v5.10.0/multiplayer/editor/pick_equip_slot2
#			mgs:v5.10.0/multiplayer/editor/save
#			mgs:v5.10.0/multiplayer/custom/edit
#

# A state stored before knife camos lacks them, and a missing macro field would fail the rows.
execute unless data storage mgs:temp editor.knife_camo run data modify storage mgs:temp editor.knife_camo set value ""
execute unless data storage mgs:temp editor.knife_camo_name run data modify storage mgs:temp editor.knife_camo_name set value "Default"

function mgs:v5.10.0/multiplayer/editor/recompute_points
function mgs:v5.10.0/multiplayer/editor/hub_base with storage mgs:temp _dlg
function mgs:v5.10.0/multiplayer/editor/hub_rows with storage mgs:temp editor
execute store result storage mgs:temp _dlg.perks int 1 run data get storage mgs:temp editor.perks
function mgs:v5.10.0/multiplayer/editor/hub_perks with storage mgs:temp _dlg

execute if data storage mgs:temp editor{primary:""} run data modify storage mgs:temp dialog.actions append value {label:["","💾 ",{"translate":"mgs.save","fallback":"Save","color":"dark_gray"}],tooltip:{"translate":"mgs.a_primary_weapon_is_required","fallback":"A primary weapon is required","color":"red"},action:{type:"run_command",command:"/trigger mgs.player.config set 103"}}
execute unless data storage mgs:temp editor{primary:""} run data modify storage mgs:temp dialog.actions append value {label:["","🌍 ",{"translate":"mgs.save_as_public","fallback":"Save as Public","color":"green","bold":true}],tooltip:{"translate":"mgs.everyone_can_see_and_use_this_loadout","fallback":"Everyone can see and use this loadout"},action:{type:"run_command",command:"/trigger mgs.player.config set 350"}}
execute unless data storage mgs:temp editor{primary:""} run data modify storage mgs:temp dialog.actions append value {label:["","🔒 ",{"translate":"mgs.save_as_private","fallback":"Save as Private","color":"yellow","bold":true}],tooltip:{"translate":"mgs.only_you_can_see_and_use_this_loadout","fallback":"Only you can see and use this loadout"},action:{type:"run_command",command:"/trigger mgs.player.config set 351"}}

function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

