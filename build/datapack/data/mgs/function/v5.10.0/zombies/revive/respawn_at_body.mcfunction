
#> mgs:v5.10.0/zombies/revive/respawn_at_body
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/respawn_near_player with storage mgs:temp _body [ at @s ]
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#

$execute positioned $(x) $(y) $(z) run function mgs:v5.10.0/zombies/revive/respawn_from_body

