
#> mgs:v5.10.0/stats/mi/game_end
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/mi/on_mission_end
#

data modify storage mgs:temp _st_roster set from storage mgs:stats rosters.mi
function mgs:v5.10.0/stats/snapshot/roster_next
function mgs:v5.10.0/stats/board/refresh_holograms

data remove storage mgs:stats rosters.mi
scoreboard players add #st_mi_game mgs.data 1

