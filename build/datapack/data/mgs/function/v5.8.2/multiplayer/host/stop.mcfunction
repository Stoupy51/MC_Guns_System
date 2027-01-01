
#> mgs:v5.8.2/multiplayer/host/stop
#
# @within	#mgs:multiplayer/host/stop
#			mgs:v5.8.2/dialog/close_then
#

execute if data storage mgs:multiplayer game{state:"lobby"} run return fail
scoreboard players set #mp_hosted mgs.data 1
function mgs:v5.8.2/multiplayer/stop

