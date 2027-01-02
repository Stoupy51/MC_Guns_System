
#> mgs:v5.10.0/maps/zombies/kino_der_toten/calls/leave
#
# @within	#mgs:maps/leave_script
#			mgs:v5.10.0/dialog/close_then
#

execute if data storage mgs:temp _base{mode:"zombies"} if data storage mgs:zombies game{map_id:"kino_der_toten"} run return run function mgs:v5.10.0/maps/zombies/kino_der_toten/leave

