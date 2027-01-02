
#> mgs:v5.10.0/stats/menu/players_down_column
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/players_next
#

scoreboard players operation #st_n mgs.data = #st_i mgs.data
scoreboard players operation #st_n mgs.data /= #3 mgs.data
scoreboard players operation #st_t mgs.data %= #3 mgs.data
scoreboard players operation #st_t mgs.data *= #st_rows mgs.data
scoreboard players operation #st_t mgs.data += #st_n mgs.data

