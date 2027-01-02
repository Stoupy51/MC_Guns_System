
#> mgs:v5.10.0/players/mp_auto
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/multiplayer/show_setup
#

execute as @a[sort=random] unless score @s mgs.zb.in_game matches 1 unless score @s mgs.mi.in_game matches 1 run function mgs:v5.10.0/players/mp_auto_one

