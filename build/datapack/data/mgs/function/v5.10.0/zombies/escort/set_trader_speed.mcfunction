
#> mgs:v5.10.0/zombies/escort/set_trader_speed
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/escort/start with storage mgs:temp _escort [ as @n[tag=mgs.zb_escort_new] ]
#
# @args		speed (unknown)
#

$attribute @s minecraft:movement_speed base set $(speed)
attribute @s minecraft:movement_speed modifier add mgs:escort_haste 0.1143 add_value

