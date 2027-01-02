
#> mgs:v5.10.0/lobby/watch/power_up_bars
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/watch/stop
#			mgs:v5.10.0/lobby/watch/multiplayer/join
#			mgs:v5.10.0/lobby/watch/zombies/join
#			mgs:v5.10.0/lobby/watch/missions/join
#

bossbar set mgs:pu_insta_kill players @a[scores={mgs.zb.in_game=1..}]
bossbar set mgs:pu_double_points players @a[scores={mgs.zb.in_game=1..}]
bossbar set mgs:pu_unlimited_ammo players @a[scores={mgs.zb.in_game=1..}]
bossbar set mgs:pu_fire_sale players @a[scores={mgs.zb.in_game=1..}]
bossbar set mgs:pu_bonfire_sale players @a[scores={mgs.zb.in_game=1..}]

