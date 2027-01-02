
#> mgs:v5.10.0/multiplayer/gamemodes/zones/turn_to
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/zones/turn with storage mgs:temp _zone_turn [ as @e[type=minecraft:text_display,tag=mgs.zone_dashes] ]
#
# @args		angle (unknown)
#

$data merge entity @s {start_interpolation:0,interpolation_duration:100,transformation:{right_rotation:{axis:[0f,0f,1f],angle:$(angle)}}}

