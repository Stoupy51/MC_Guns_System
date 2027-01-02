
#> mgs:v5.10.0/stats/mp/second
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/progression/tick_player
#

scoreboard players add @s mgs.st.mp.time 1
execute unless score @s mgs.st.mp.game_id = #st_mp_game mgs.data run function mgs:v5.10.0/stats/mp/join_roster

