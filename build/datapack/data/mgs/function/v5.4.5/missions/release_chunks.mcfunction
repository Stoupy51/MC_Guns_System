
#> mgs:v5.4.5/missions/release_chunks
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/missions/stop
#			mgs:v5.4.5/missions/release_chunks
#

function mgs:v5.4.5/missions/release_chunk with storage mgs:missions game.kept_chunks[0]
data remove storage mgs:missions game.kept_chunks[0]
execute if data storage mgs:missions game.kept_chunks[0] run function mgs:v5.4.5/missions/release_chunks

