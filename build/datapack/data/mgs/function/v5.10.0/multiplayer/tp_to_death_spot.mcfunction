
#> mgs:v5.10.0/multiplayer/tp_to_death_spot
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/return_to_death_spot with storage mgs:temp _death
#
# @args		dimension (unknown)
#			x (unknown)
#			y (unknown)
#			z (unknown)
#

$execute in $(dimension) run tp @s $(x) $(y) $(z)

