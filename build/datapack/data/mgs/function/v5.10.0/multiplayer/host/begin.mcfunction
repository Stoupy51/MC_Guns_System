
#> mgs:v5.10.0/multiplayer/host/begin
#
# @within	#mgs:multiplayer/host/begin
#			mgs:v5.10.0/dialog/close_then
#

execute unless data storage mgs:multiplayer game{state:"preparing"} run return fail
execute unless score #mp_host_wait mgs.data matches 1 run return fail
scoreboard players set #mp_host_wait mgs.data 0
function mgs:v5.10.0/multiplayer/begin_prep

