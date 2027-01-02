
#> mgs:v5.10.0/shared/check_chunks_loaded
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/check_map_loaded with storage mgs:temp _load_iter[0]
#			mgs:v5.10.0/shared/check_chunks_loaded with storage mgs:temp _load_iter[0]
#
# @args		x (unknown)
#			z (unknown)
#

$execute unless loaded $(x) 0 $(z) run return run scoreboard players set #map_loaded mgs.data 0
data remove storage mgs:temp _load_iter[0]
execute if data storage mgs:temp _load_iter[0] run function mgs:v5.10.0/shared/check_chunks_loaded with storage mgs:temp _load_iter[0]

