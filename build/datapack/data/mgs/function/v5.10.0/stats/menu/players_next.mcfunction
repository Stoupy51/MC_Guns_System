
#> mgs:v5.10.0/stats/menu/players_next
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/players_list
#			mgs:v5.10.0/stats/menu/players_next
#

execute if score #st_i mgs.data >= #st_count mgs.data run return 0

scoreboard players operation #st_t mgs.data = #st_i mgs.data
execute if score #st_i mgs.data < #st_grid mgs.data run function mgs:v5.10.0/stats/menu/players_down_column
execute store result storage mgs:temp _sp.rank int 1 run scoreboard players operation #st_t mgs.data += #st_first mgs.data
function mgs:v5.10.0/stats/menu/players_uuid with storage mgs:temp _sp

scoreboard players add #st_i mgs.data 1
function mgs:v5.10.0/stats/menu/players_next

