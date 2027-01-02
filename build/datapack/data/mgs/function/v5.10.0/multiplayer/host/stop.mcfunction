
#> mgs:v5.10.0/multiplayer/host/stop
#
# @within	#mgs:multiplayer/host/stop
#			mgs:v5.10.0/dialog/close_then
#

execute if data storage mgs:multiplayer game{state:"lobby"} run return fail
scoreboard players set #mp_hosted mgs.data 1
function mgs:v5.10.0/multiplayer/stop

