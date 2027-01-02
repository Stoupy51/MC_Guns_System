
#> mgs:v5.10.0/multiplayer/host/join
#
# @within	#mgs:multiplayer/host/join
#			mgs:v5.10.0/dialog/close_then
#

execute if score @s mgs.mp.in_game matches 1 if score @s mgs.mp.match = #mp_match mgs.data run return run function mgs:v5.10.0/multiplayer/host/join_countdown
execute if score @s mgs.mp.in_game matches 1 run function mgs:v5.10.0/multiplayer/reset_player
execute unless data storage mgs:multiplayer game{state:"preparing"} unless data storage mgs:multiplayer game{state:"active"} run return fail

scoreboard players set @s mgs.mp.team 0
function mgs:v5.10.0/multiplayer/join_game
function mgs:v5.10.0/multiplayer/host/join_countdown

