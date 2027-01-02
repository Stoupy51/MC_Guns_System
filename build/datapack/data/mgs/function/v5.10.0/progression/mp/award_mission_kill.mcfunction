
#> mgs:v5.10.0/progression/mp/award_mission_kill
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/xp/on_enemy_killed
#

# A mission enemy, worth less than a player because there are far more of them
scoreboard players add @s mgs.mp.xp_total 3
scoreboard players add @s mgs.mp.xp_prog 3
scoreboard players add @s mgs.mp.xp_session 3
function mgs:v5.10.0/progression/mp/settle

