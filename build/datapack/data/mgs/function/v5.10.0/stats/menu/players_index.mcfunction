
#> mgs:v5.10.0/stats/menu/players_index
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/players_name with storage mgs:temp _sp
#
# @args		name (unknown)
#			kind (unknown)
#

$execute store result storage mgs:temp _sp.i int 1 store result score #st_t mgs.data run scoreboard players get $(name) mgs.st.index
scoreboard players operation #st_t mgs.data *= #4 mgs.data
execute store result storage mgs:temp _sp.trigger int 1 run scoreboard players add #st_t mgs.data 100000
$function mgs:v5.10.0/stats/menu/players_button_$(kind) with storage mgs:temp _sp

