
#> mgs:v5.4.5/stats/zb/second
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/progression/tick_player
#

scoreboard players add @s mgs.st.zb.time 1
execute unless score @s mgs.st.zb.game_id = #st_zb_game mgs.data run function mgs:v5.4.5/stats/zb/join_roster

