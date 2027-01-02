
#> mgs:v5.10.0/multiplayer/xp/on_game_end
#
# @within	#mgs:multiplayer/on_game_end
#			mgs:v5.10.0/dialog/close_then
#

execute if score #mp_played mgs.data matches 0 run return 0

execute as @a[scores={mgs.mp.in_game=1},tag=mgs.xp_winner] run function mgs:v5.10.0/progression/mp/award_match_win
execute as @a[scores={mgs.mp.in_game=1},tag=!mgs.xp_winner] run function mgs:v5.10.0/progression/mp/award_match_loss
execute as @a[scores={mgs.mp.in_game=1,mgs.mp.deaths=0},tag=mgs.xp_winner] run advancement grant @s only mgs:challenges/mp/flawless

