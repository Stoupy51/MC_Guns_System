
#> mgs:v5.10.0/stats/zb/game_end
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/zb/on_game_end
#

function mgs:v5.10.0/stats/board/zb_game

data modify storage mgs:temp _st_roster set from storage mgs:stats rosters.zb
function mgs:v5.10.0/stats/snapshot/roster_next
function mgs:v5.10.0/stats/board/refresh_holograms

data remove storage mgs:stats rosters.zb
scoreboard players add #st_zb_game mgs.data 1

