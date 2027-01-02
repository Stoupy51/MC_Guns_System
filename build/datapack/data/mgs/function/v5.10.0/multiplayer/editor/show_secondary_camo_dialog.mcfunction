
#> mgs:v5.10.0/multiplayer/editor/show_secondary_camo_dialog
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/pick_secondary
#			mgs:v5.10.0/multiplayer/editor/pick_overkill_secondary
#			mgs:v5.10.0/multiplayer/editor/pick_secondary_scope
#

function mgs:v5.10.0/multiplayer/editor/recompute_points
data modify storage mgs:temp _dlg merge value {title:'{translate:"mgs.secondary_camo",fallback:"Secondary Camo",color:"gold",bold:true}',hint:'{translate:"mgs.free_cosmetic_only",fallback:"Free, cosmetic only",color:"gray"}',columns:1}
function mgs:v5.10.0/multiplayer/editor/submenu_base with storage mgs:temp _dlg
function mgs:v5.10.0/multiplayer/editor/show_secondary_camo_dialog_buttons with storage mgs:temp editor
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

