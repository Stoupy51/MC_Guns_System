
#> mgs:v5.10.0/stats/menu/players_uuid
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/players_next with storage mgs:temp _sp
#
# @args		rank (unknown)
#

$data modify storage mgs:temp _sp.uuid set from storage mgs:stats leaderboards.time[$(rank)].uuid
$execute store result score #st_t mgs.data run data get storage mgs:stats leaderboards.time[$(rank)].value
scoreboard players operation #st_t mgs.data /= #60 mgs.data
scoreboard players operation #st_n mgs.data = #st_t mgs.data
execute store result storage mgs:temp _sp.hours int 1 run scoreboard players operation #st_n mgs.data /= #60 mgs.data
execute store result storage mgs:temp _sp.minutes int 1 run scoreboard players operation #st_t mgs.data %= #60 mgs.data
function mgs:v5.10.0/stats/menu/players_name with storage mgs:temp _sp

