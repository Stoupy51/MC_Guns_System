
#> mgs:v5.10.0/stats/board/maps_button
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/board/maps_next with storage mgs:temp _lb_maps[0]
#
# @args		name (unknown)
#			trigger (unknown)
#

$data modify storage mgs:temp dialog.actions append value {label:{text:"$(name)",color:"yellow"},action:{type:"run_command",command:"/trigger mgs.player.config set $(trigger)"}}

