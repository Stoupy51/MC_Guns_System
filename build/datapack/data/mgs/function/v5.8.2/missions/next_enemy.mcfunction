
#> mgs:v5.8.2/missions/next_enemy
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/missions/find_dead_enemies
#			mgs:v5.8.2/missions/next_enemy
#

function mgs:v5.8.2/missions/check_enemy with storage mgs:temp _enemy_iter[0]
data remove storage mgs:temp _enemy_iter[0]
execute if data storage mgs:temp _enemy_iter[0] run function mgs:v5.8.2/missions/next_enemy

