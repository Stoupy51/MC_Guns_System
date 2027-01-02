
#> mgs:v5.10.0/multiplayer/editor/show_primary_mags_dialog
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute if data storage mgs:temp editor{primary:""} run return run function mgs:v5.10.0/multiplayer/editor/hub
function mgs:v5.10.0/multiplayer/editor/recompute_points
data modify storage mgs:temp _dlg merge value {title:'{translate:"mgs.primary_magazines",fallback:"Primary Magazines",color:"gold",bold:true}',hint:'[{text:"1 ",color:"gray"}, {translate:"mgs.point_per_magazine",fallback:"point per magazine"}]',columns:1}
function mgs:v5.10.0/multiplayer/editor/submenu_base with storage mgs:temp _dlg
function mgs:v5.10.0/multiplayer/editor/show_primary_mags_dialog_buttons with storage mgs:temp editor
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

