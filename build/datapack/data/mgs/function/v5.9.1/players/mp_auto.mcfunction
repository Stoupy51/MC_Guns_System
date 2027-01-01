
#> mgs:v5.9.1/players/mp_auto
#
# @within	mgs:v5.9.1/dialog/close_then
#			string in mgs:v5.9.1/multiplayer/show_setup
#

execute as @a[sort=random] unless score @s mgs.zb.in_game matches 1 unless score @s mgs.mi.in_game matches 1 run function mgs:v5.9.1/players/mp_auto_one

