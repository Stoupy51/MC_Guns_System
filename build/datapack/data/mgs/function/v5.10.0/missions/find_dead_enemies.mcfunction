
#> mgs:v5.10.0/missions/find_dead_enemies
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/game_tick
#

tag @e[tag=mgs.mission_enemy] add mgs.alive
data modify storage mgs:temp _enemy_iter set from storage mgs:missions enemies
function mgs:v5.10.0/missions/next_enemy
tag @e[tag=mgs.alive] remove mgs.alive

