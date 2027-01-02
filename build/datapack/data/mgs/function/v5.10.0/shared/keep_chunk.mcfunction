
#> mgs:v5.10.0/shared/keep_chunk
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/keep_rows with storage mgs:temp _chunk
#			mgs:v5.10.0/missions/load_enemy_iter with storage mgs:temp _chunk
#
# @args		x (unknown)
#			z (unknown)
#			mode (unknown)
#

$execute store success score #chunk_added mgs.data run forceload add $(x) $(z)
$execute if score #chunk_added mgs.data matches 1 run data modify storage mgs:$(mode) game.kept_chunks append value {x:$(x),z:$(z)}

