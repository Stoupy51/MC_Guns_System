
#> mgs:v5.8.2/multiplayer/choose
#
# @within	mgs:v5.8.2/dialog/close_then
#			dialog mgs:v5.8.2/multiplayer/setup/gamemode
#
# @args		field (unknown)
#			value (unknown)
#

execute unless data storage mgs:multiplayer game{state:"lobby"} run return run dialog show @s mgs:v5.8.2/multiplayer/setup/running
$data modify storage mgs:multiplayer game.$(field) set value "$(value)"

