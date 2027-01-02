
#> mgs:v5.10.0/multiplayer/editor/hub_perks
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/editor/hub with storage mgs:temp _dlg
#
# @args		perks (unknown)
#

$data modify storage mgs:temp dialog.actions append value {label:["","⭐ ",{"text":"$(perks)/3 perks"}],tooltip:[{"text":"1 ","color":"gray"}, {"translate":"mgs.point_each","fallback":"point each"}],action:{type:"run_command",command:"/trigger mgs.player.config set 110"}}

