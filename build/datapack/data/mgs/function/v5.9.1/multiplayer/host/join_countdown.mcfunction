
#> mgs:v5.9.1/multiplayer/host/join_countdown
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/multiplayer/host/join
#

execute unless data storage mgs:multiplayer game{state:"preparing"} run return 1
execute unless score #mp_host_wait mgs.data matches 0 run return 1
function mgs:v5.9.1/multiplayer/prep_freeze
function mgs:v5.9.1/multiplayer/select_class

