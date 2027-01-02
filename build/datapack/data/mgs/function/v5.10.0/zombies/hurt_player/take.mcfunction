
#> mgs:v5.10.0/zombies/hurt_player/take
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/traps/damage_fire {amount:5,source:"minecraft:on_fire"}
#			mgs:v5.10.0/zombies/traps/damage_electric {amount:5,source:"minecraft:lightning_bolt"}
#			mgs:v5.10.0/zombies/traps/turret_hit {amount:2,source:"mgs:bullet"}
#
# @args		amount (int)
#			source (string)
#

$data modify storage mgs:temp _hit set value {amount:$(amount),source:"$(source)"}
execute unless function mgs:v5.10.0/zombies/hurt_player/goes_down run function mgs:v5.10.0/zombies/hurt_player/deal with storage mgs:temp _hit

