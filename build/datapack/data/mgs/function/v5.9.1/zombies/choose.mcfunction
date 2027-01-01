
#> mgs:v5.9.1/zombies/choose
#
# @within	mgs:v5.9.1/dialog/close_then
#			dialog mgs:v5.9.1/zombies/setup/variant
#
# @args		field (unknown)
#			value (unknown)
#

execute unless data storage mgs:zombies game{state:"lobby"} run return run dialog show @s mgs:v5.9.1/zombies/setup/running
$data modify storage mgs:zombies game.$(field) set value "$(value)"

