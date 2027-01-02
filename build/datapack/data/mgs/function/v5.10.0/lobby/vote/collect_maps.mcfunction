
#> mgs:v5.10.0/lobby/vote/collect_maps
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/multiplayer/map_round with storage mgs:lobby multiplayer.preset
#			mgs:v5.10.0/lobby/zombies/collect_options {mode:"zombies",field:"spawning_points.players"}
#			mgs:v5.10.0/lobby/missions/collect_options {mode:"missions",field:"spawning_points.mission"}
#
# @args		mode (string)
#			field (string)
#

$function mgs:v5.10.0/lobby/vote/free_maps {mode:"$(mode)"}
data modify storage mgs:temp _lv_iter set from storage mgs:temp _lv_maps
data modify storage mgs:temp _lv_opts set value []
$execute if data storage mgs:temp _lv_iter[0] run function mgs:v5.10.0/lobby/vote/collect_map {field:"$(field)"}
function mgs:v5.10.0/lobby/vote/trim_maps
$data modify storage mgs:lobby $(mode).options set from storage mgs:temp _lv_opts
$data modify storage mgs:lobby $(mode).busy set from storage mgs:temp _lv_busy

