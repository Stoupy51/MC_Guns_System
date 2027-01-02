
#> mgs:v5.10.0/multiplayer/kill_cam/check_time_window
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/game_tick
#

execute unless data storage mgs:multiplayer game{gamemode:"ffa"} unless data storage mgs:multiplayer game{gamemode:"tdm"} unless data storage mgs:multiplayer game{gamemode:"snd"} run return fail
function mgs:v5.10.0/multiplayer/kill_cam/open

