
#> mgs:v5.10.0/multiplayer/kill_cam/pick_step
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/kill_cam/pick_final_death
#			mgs:v5.10.0/multiplayer/kill_cam/pick_step
#

execute unless data storage mgs:kill_cam deaths[-1] run return fail
scoreboard players set #kc_hit mgs.data 0
execute store result score #kc_by mgs.data run data get storage mgs:kill_cam deaths[-1].killer
execute store result score #kc_team_of mgs.data run data get storage mgs:kill_cam deaths[-1].team
execute if data storage mgs:multiplayer game{gamemode:"ffa"} as @a[tag=mgs.xp_winner] if score @s bs.id = #kc_by mgs.data run scoreboard players set #kc_hit mgs.data 1
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} if score #kc_team_of mgs.data = #kc_win_team mgs.data run scoreboard players set #kc_hit mgs.data 1
execute if score #kc_hit mgs.data matches 1 run return run scoreboard players set #kc_final mgs.data 2
data remove storage mgs:kill_cam deaths[-1]
function mgs:v5.10.0/multiplayer/kill_cam/pick_step

