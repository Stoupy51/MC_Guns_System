
#> mgs:v5.10.0/zombies/perks/electric_cherry_hit
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/perks/electric_cherry_damage {scale:"$(scale)"}
#
# @args		scale (string)
#

$execute store result storage mgs:temp _ec_dmg.amount int $(scale) run scoreboard players get @s mgs.zb.max_hp
data modify storage mgs:temp _ec_dmg.type set value "minecraft:lightning_bolt"
particle minecraft:electric_spark ~ ~1 ~ 0.3 0.5 0.3 0.1 12
effect give @s minecraft:slowness 3 3 true
function mgs:v5.10.0/zombies/traps/apply_trap_damage with storage mgs:temp _ec_dmg

