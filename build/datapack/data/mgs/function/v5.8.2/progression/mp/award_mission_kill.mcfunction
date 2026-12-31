
#> mgs:v5.8.2/progression/mp/award_mission_kill
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/missions/xp/on_enemy_killed
#

# A mission enemy, worth less than a player because there are far more of them
scoreboard players add @s mgs.mp.xp_total 3
scoreboard players add @s mgs.mp.xp_prog 3
scoreboard players add @s mgs.mp.xp_session 3
function mgs:v5.8.2/progression/mp/settle

