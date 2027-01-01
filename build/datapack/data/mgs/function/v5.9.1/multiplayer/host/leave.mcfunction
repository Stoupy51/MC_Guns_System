
#> mgs:v5.9.1/multiplayer/host/leave
#
# @within	#mgs:multiplayer/host/leave
#			mgs:v5.9.1/dialog/close_then
#

execute unless score @s mgs.mp.in_game matches 1 run return fail
function mgs:v5.9.1/shared/maps/call_script_at_base {mode:"multiplayer",script:"leave"}
function mgs:v5.9.1/multiplayer/reset_player
function mgs:v5.9.1/player/fx_reset

