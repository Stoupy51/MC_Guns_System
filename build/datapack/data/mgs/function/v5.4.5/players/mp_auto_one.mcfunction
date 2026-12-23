
#> mgs:v5.4.5/players/mp_auto_one
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/players/mp_auto [ as @a[sort=random] ]
#

execute unless score @s mgs.mp.in_game matches 1 unless data storage mgs:multiplayer game{state:"lobby"} unless data storage mgs:multiplayer game{state:"ended"} run function mgs:v5.4.5/multiplayer/join_game
function mgs:v5.4.5/multiplayer/auto_assign_team

