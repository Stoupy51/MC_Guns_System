
#> mgs:v5.10.0/lobby/send_home
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute unless score #public_lobby mgs.config matches 1 run return fail
scoreboard players set @s mgs.lobby.queue 0
function mgs:v5.10.0/lobby/watch/leave
function mgs:v5.10.0/lobby/leave_games
execute if score #lv_in_game mgs.data matches 0 run function mgs:v5.10.0/lobby/return

