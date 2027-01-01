
#> mgs:v5.9.1/lobby/zombies/collect_options
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/lobby/zombies/open_vote
#			mgs:v5.9.1/lobby/zombies/refresh_vote
#

scoreboard players operation #lv_zb_revision mgs.data = #maps_revision mgs.data
function mgs:v5.9.1/lobby/vote/collect_maps {mode:"zombies",field:"spawning_points.players"}
function mgs:v5.9.1/lobby/vote/finish_options {mode:"zombies"}

