
#> mgs:v5.10.0/lobby/zombies/collect_options
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/zombies/open_vote
#			mgs:v5.10.0/lobby/zombies/refresh_vote
#

scoreboard players operation #lv_zb_revision mgs.data = #maps_revision mgs.data
function mgs:v5.10.0/lobby/vote/collect_maps {mode:"zombies",field:"spawning_points.players"}
function mgs:v5.10.0/lobby/vote/finish_options {mode:"zombies"}

