
#> mgs:v5.10.0/missions/choose
#
# @within	mgs:v5.10.0/dialog/close_then
#
# @args		field (unknown)
#			value (unknown)
#

execute unless data storage mgs:missions game{state:"lobby"} run return run dialog show @s mgs:v5.10.0/missions/setup/running
$data modify storage mgs:missions game.$(field) set value "$(value)"

