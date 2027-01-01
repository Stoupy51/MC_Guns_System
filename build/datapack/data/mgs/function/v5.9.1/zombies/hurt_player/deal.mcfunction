
#> mgs:v5.9.1/zombies/hurt_player/deal
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/zombies/hurt_player/on_simulated_hit with storage mgs:temp _hit
#			mgs:v5.9.1/zombies/hurt_player/take with storage mgs:temp _hit
#			mgs:v5.9.1/zombies/hurt_player/goes_down with storage mgs:temp _hit
#
# @args		amount (float)
#			source (string)
#

$return run damage @s $(amount) $(source)

