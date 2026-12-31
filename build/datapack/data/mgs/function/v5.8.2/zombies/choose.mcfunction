
#> mgs:v5.8.2/zombies/choose
#
# @within	mgs:v5.8.2/dialog/close_then
#			dialog mgs:v5.8.2/zombies/setup/variant
#
# @args		field (unknown)
#			value (unknown)
#

execute unless data storage mgs:zombies game{state:"lobby"} run return run dialog show @s mgs:v5.8.2/zombies/setup/running
$data modify storage mgs:zombies game.$(field) set value "$(value)"

