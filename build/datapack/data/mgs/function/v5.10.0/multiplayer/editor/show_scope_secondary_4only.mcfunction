
#> mgs:v5.10.0/multiplayer/editor/show_scope_secondary_4only
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/pick_secondary
#

function mgs:v5.10.0/multiplayer/editor/recompute_points
data modify storage mgs:temp _dlg merge value {title:'{translate:"mgs.secondary_scope",fallback:"Secondary Scope",color:"gold",bold:true}',hint:'{translate:"mgs.1_point_for_a_scope_iron_sights_are_free",fallback:"1 point for a scope, iron sights are free",color:"gray"}',columns:1}
function mgs:v5.10.0/multiplayer/editor/submenu_base with storage mgs:temp _dlg
function mgs:v5.10.0/multiplayer/editor/show_scope_secondary_4only_buttons with storage mgs:temp editor
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

