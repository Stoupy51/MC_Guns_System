
#> mgs:v5.10.0/zombies/mystery_box/ensure_random_block
#
# @within	mgs:v5.10.0/load/confirm_load
#			mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/build_pool
#			mgs:v5.10.0/zombies/mystery_box/try_use
#

execute in minecraft:overworld run forceload add -30000000 1600
execute in minecraft:overworld unless block -30000000 0 1606 minecraft:decorated_pot run setblock -30000000 0 1606 minecraft:decorated_pot

