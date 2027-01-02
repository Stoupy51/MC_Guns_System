
#> mgs:v5.10.0/multiplayer/kill_cam/pick_final_death
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/kill_cam/start
#

scoreboard players set #kc_win_team mgs.data 0
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} if score #red mgs.mp.team > #blue mgs.mp.team run scoreboard players set #kc_win_team mgs.data 1
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} if score #blue mgs.mp.team > #red mgs.mp.team run scoreboard players set #kc_win_team mgs.data 2
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} if score #kc_win_team mgs.data matches 0 run return fail
function mgs:v5.10.0/multiplayer/kill_cam/pick_step

