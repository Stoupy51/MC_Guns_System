
#> mgs:v5.10.0/multiplayer/editor/show_equip_slot2_dialog
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

function mgs:v5.10.0/multiplayer/editor/recompute_points
data modify storage mgs:temp _dlg merge value {title:'[{translate:"mgs.grenade",fallback:"Grenade",color:"gold",bold:true}, " 2"]',hint:'[{text:"1 ",color:"gray"}, {translate:"mgs.point",fallback:"point"}]',columns:1}
function mgs:v5.10.0/multiplayer/editor/submenu_base with storage mgs:temp _dlg
function mgs:v5.10.0/multiplayer/editor/show_equip_slot2_dialog_buttons with storage mgs:temp editor
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

