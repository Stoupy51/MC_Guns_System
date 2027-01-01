
#> mgs:v5.9.1/missions/xp/on_enemy_killed
#
# @executed	as the player & at current position
#
# @within	advancement mgs:v5.9.1/missions/killed_enemy
#			mgs:v5.9.1/dialog/close_then
#

advancement revoke @s only mgs:v5.9.1/missions/killed_enemy
execute unless data storage mgs:missions game{state:"active"} run return fail
execute unless score @s mgs.mi.in_game matches 1 run return fail

function mgs:v5.9.1/progression/mp/award_mission_kill

