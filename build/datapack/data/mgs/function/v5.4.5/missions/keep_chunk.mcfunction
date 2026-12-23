
#> mgs:v5.4.5/missions/keep_chunk
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/missions/load_enemy_iter with storage mgs:temp _chunk
#
# @args		x (unknown)
#			z (unknown)
#

$execute store success score #chunk_added mgs.data run forceload add $(x) $(z)
execute if score #chunk_added mgs.data matches 1 run data modify storage mgs:missions game.kept_chunks append from storage mgs:temp _chunk

