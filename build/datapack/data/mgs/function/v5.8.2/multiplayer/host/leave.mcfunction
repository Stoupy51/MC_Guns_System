
#> mgs:v5.8.2/multiplayer/host/leave
#
# @within	#mgs:multiplayer/host/leave
#			mgs:v5.8.2/dialog/close_then
#

execute unless score @s mgs.mp.in_game matches 1 run return fail
function mgs:v5.8.2/shared/maps/call_script_at_base {mode:"multiplayer",script:"leave"}
function mgs:v5.8.2/multiplayer/reset_player
function mgs:v5.8.2/player/fx_reset

