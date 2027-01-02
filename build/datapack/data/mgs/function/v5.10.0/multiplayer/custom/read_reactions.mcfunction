
#> mgs:v5.10.0/multiplayer/custom/read_reactions
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/custom/card with storage mgs:temp _target
#			mgs:v5.10.0/multiplayer/custom/list_row with storage mgs:temp _target
#
# @args		pid (unknown)
#			id (unknown)
#

$execute store success score #is_fav mgs.data if data storage mgs:multiplayer player_data[{pid:$(pid)}].favorites[{id:$(id)}]
$execute store success score #is_liked mgs.data if data storage mgs:multiplayer player_data[{pid:$(pid)}].liked[{id:$(id)}]

