
#> mgs:v5.10.0/stats/mp/game_end
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/mp/on_game_end
#

data modify storage mgs:temp _st_roster set from storage mgs:stats rosters.mp
function mgs:v5.10.0/stats/snapshot/roster_next
function mgs:v5.10.0/stats/board/refresh_holograms

data remove storage mgs:stats rosters.mp
scoreboard players add #st_mp_game mgs.data 1

