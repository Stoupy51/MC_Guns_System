
#> mgs:v5.10.0/shared/release_chunks
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/release_chunks {mode:"$(mode)"}
#			mgs:v5.10.0/zombies/stop {mode:"zombies"}
#			mgs:v5.10.0/multiplayer/stop {mode:"multiplayer"}
#			mgs:v5.10.0/missions/stop {mode:"missions"}
#
# @args		mode (string)
#

$execute unless data storage mgs:$(mode) game.kept_chunks[0] run return 0
$function mgs:v5.10.0/shared/release_chunk with storage mgs:$(mode) game.kept_chunks[0]
$data remove storage mgs:$(mode) game.kept_chunks[0]
$function mgs:v5.10.0/shared/release_chunks {mode:"$(mode)"}

