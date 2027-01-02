
#> mgs:v5.10.0/lobby/missions/collect_options
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/missions/open_vote
#			mgs:v5.10.0/lobby/missions/refresh_vote
#

scoreboard players operation #lv_mi_revision mgs.data = #maps_revision mgs.data
function mgs:v5.10.0/lobby/vote/collect_maps {mode:"missions",field:"spawning_points.mission"}
function mgs:v5.10.0/lobby/vote/finish_options {mode:"missions"}

