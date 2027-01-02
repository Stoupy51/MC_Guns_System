
#> mgs:v5.10.0/missions/check_enemy
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/next_enemy with storage mgs:temp _enemy_iter[0]
#
# @args		uuid (unknown)
#

$execute as $(uuid) if entity @s[tag=!mgs.alive,tag=!mgs.drop_done] at @s run function mgs:v5.10.0/missions/drop_enemy_weapon

