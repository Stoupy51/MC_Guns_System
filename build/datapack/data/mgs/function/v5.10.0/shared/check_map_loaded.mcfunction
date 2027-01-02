
#> mgs:v5.10.0/shared/check_map_loaded
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/preload_complete {mode:"zombies"}
#			mgs:v5.10.0/multiplayer/preload_complete {mode:"multiplayer"}
#			mgs:v5.10.0/missions/preload_complete {mode:"missions"}
#
# @args		mode (string)
#

scoreboard players set #map_loaded mgs.data 1
data remove storage mgs:temp _load_iter
$data modify storage mgs:temp _load_iter set from storage mgs:$(mode) game.kept_chunks
execute if data storage mgs:temp _load_iter[0] run function mgs:v5.10.0/shared/check_chunks_loaded with storage mgs:temp _load_iter[0]

