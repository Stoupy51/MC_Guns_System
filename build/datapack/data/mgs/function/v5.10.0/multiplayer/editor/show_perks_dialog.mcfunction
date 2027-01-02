
#> mgs:v5.10.0/multiplayer/editor/show_perks_dialog
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#			mgs:v5.10.0/multiplayer/editor/pick_perk
#

function mgs:v5.10.0/multiplayer/editor/recompute_points
data modify storage mgs:temp _dlg merge value {title:'{translate:"mgs.perks",fallback:"Perks",color:"gold",bold:true}',hint:'[{text:"1 ",color:"gray"}, {translate:"mgs.point_each_3_at_most",fallback:"point each, 3 at most"}]',columns:1}
function mgs:v5.10.0/multiplayer/editor/submenu_base with storage mgs:temp _dlg
function mgs:v5.10.0/multiplayer/editor/show_perks_dialog_buttons with storage mgs:temp editor
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

