
#> mgs:v5.10.0/shared/maps/select_entry
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/maps/select_iter with storage mgs:temp _map_entry
#
# @args		name (unknown)
#			color (unknown)
#			description (unknown)
#			mode (unknown)
#			id (unknown)
#

$data modify storage mgs:temp dialog.actions append value {label:{text:"$(name)",color:"$(color)"},tooltip:{text:"$(description)"},action:{type:"run_command",command:"/function mgs:v5.10.0/$(mode)/choose {field:\"map_id\",value:\"$(id)\"}"}}

