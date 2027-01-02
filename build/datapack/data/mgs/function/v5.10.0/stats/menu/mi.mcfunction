
#> mgs:v5.10.0/stats/menu/mi
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/view
#

data modify storage mgs:temp _sv.d set value {games:0,completed:0,kills:0,headshots:0,shots:0,hits:0,deaths:0,time:0}
data modify storage mgs:temp _sv.d merge from storage mgs:temp _sv.p.mi
data modify storage mgs:temp _sv.d.name set from storage mgs:temp _sv.p.name
data modify storage mgs:temp _sv.d.i set from storage mgs:temp _sv.i
execute store result score #st_t mgs.data run data get storage mgs:temp _sv.d.time
scoreboard players operation #st_t mgs.data /= #60 mgs.data
scoreboard players operation #st_n mgs.data = #st_t mgs.data
execute store result storage mgs:temp _sv.d.time_h int 1 run scoreboard players operation #st_n mgs.data /= #60 mgs.data
execute store result storage mgs:temp _sv.d.time_m int 1 run scoreboard players operation #st_t mgs.data %= #60 mgs.data
execute store result score #st_n mgs.data run data get storage mgs:temp _sv.d.kills 10
execute store result score #st_d mgs.data run data get storage mgs:temp _sv.d.deaths
execute if score #st_d mgs.data matches 0 run scoreboard players set #st_d mgs.data 1
scoreboard players operation #st_n mgs.data /= #st_d mgs.data
scoreboard players operation #st_d mgs.data = #st_n mgs.data
execute store result storage mgs:temp _sv.d.kd_i int 1 run scoreboard players operation #st_n mgs.data /= #10 mgs.data
execute store result storage mgs:temp _sv.d.kd_d int 1 run scoreboard players operation #st_d mgs.data %= #10 mgs.data
execute store result score #st_n mgs.data run data get storage mgs:temp _sv.d.hits 1000
execute store result score #st_d mgs.data run data get storage mgs:temp _sv.d.shots
execute if score #st_d mgs.data matches 0 run scoreboard players set #st_d mgs.data 1
scoreboard players operation #st_n mgs.data /= #st_d mgs.data
scoreboard players operation #st_d mgs.data = #st_n mgs.data
execute store result storage mgs:temp _sv.d.accuracy_i int 1 run scoreboard players operation #st_n mgs.data /= #10 mgs.data
execute store result storage mgs:temp _sv.d.accuracy_d int 1 run scoreboard players operation #st_d mgs.data %= #10 mgs.data
function mgs:v5.10.0/stats/menu/mi_texts with storage mgs:temp _sv.d
function mgs:v5.10.0/stats/menu/dots {key:"games"}
function mgs:v5.10.0/stats/menu/dots {key:"completed"}
function mgs:v5.10.0/stats/menu/dots {key:"time"}
function mgs:v5.10.0/stats/menu/dots {key:"kills"}
function mgs:v5.10.0/stats/menu/dots {key:"deaths"}
function mgs:v5.10.0/stats/menu/dots {key:"kd"}
function mgs:v5.10.0/stats/menu/dots {key:"headshots"}
function mgs:v5.10.0/stats/menu/dots {key:"accuracy"}
function mgs:v5.10.0/stats/menu/dots {key:"shots"}
function mgs:v5.10.0/stats/menu/dots {key:"hits"}
function mgs:v5.10.0/stats/menu/mi_dialog with storage mgs:temp _sv.d

