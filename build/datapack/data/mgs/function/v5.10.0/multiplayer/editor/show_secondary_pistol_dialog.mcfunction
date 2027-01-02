
#> mgs:v5.10.0/multiplayer/editor/show_secondary_pistol_dialog
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/show_secondary_dialog
#

function mgs:v5.10.0/multiplayer/editor/recompute_points
data modify storage mgs:temp _dlg merge value {title:'{translate:"mgs.secondary_weapon_2",fallback:"Secondary Weapon",color:"gold",bold:true}',hint:'[{text:"1 ",color:"gray"}, {translate:"mgs.point_plus_1_per_magazine",fallback:"point, plus 1 per magazine"}]',columns:2}
function mgs:v5.10.0/multiplayer/editor/submenu_base with storage mgs:temp _dlg
function mgs:v5.10.0/multiplayer/editor/show_secondary_pistol_dialog_buttons with storage mgs:temp editor
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

