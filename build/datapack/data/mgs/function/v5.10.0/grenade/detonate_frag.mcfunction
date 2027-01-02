
#> mgs:v5.10.0/grenade/detonate_frag
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/detonate
#			mgs:v5.10.0/zombies/monkey/burst
#

particle explosion ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
particle flame ~ ~ ~ 1 1 1 0.1 100 force @a[distance=..128]
particle campfire_cosy_smoke ~ ~ ~ 1.5 1.5 1.5 0.05 100 force @a[distance=..128]
particle campfire_signal_smoke ~ ~ ~ 0.5 0.5 0.5 0.05 20 force @a[distance=..128]
particle lava ~ ~ ~ 1 1 1 0 30 force @a[distance=..128]

playsound minecraft:entity.generic.explode player @a[distance=..64] ~ ~ ~ 2 0.8

# RealisticExplosionLibrary, when grenade_explosion_power > 0.
execute if score #grenade_explosion_power mgs.config matches 1.. run function mgs:v5.10.0/grenade/realistic_explosion

# Read by projectile/damage_entity.
execute store result score #ctr_x mgs.data run data get entity @s Pos[0] 1000
execute store result score #ctr_y mgs.data run data get entity @s Pos[1] 1000
execute store result score #ctr_z mgs.data run data get entity @s Pos[2] 1000

data modify storage mgs:temp expl.expl_damage set from entity @s data.config.expl_damage
data modify storage mgs:temp expl.expl_decay set from entity @s data.config.expl_decay
data modify storage mgs:temp expl.expl_radius set from entity @s data.config.expl_radius

# The model of a grenade is its item, which has no base weapon.
data modify storage mgs:temp expl.base_weapon set from entity @s data.config.proj_model
data modify storage mgs:temp expl.base_weapon set from entity @s data.config.base_weapon

# Read off the shot: the enemy who fired it may be dead by now.
execute store success score #enemy_blast mgs.data if entity @s[tag=mgs.enemy_shot]

function mgs:v5.10.0/projectile/tag_shooter

# Macro, for the configurable radius.
execute store result storage mgs:temp expl.radius_float float 1 run data get entity @s data.config.expl_radius
function mgs:v5.10.0/projectile/damage_area with storage mgs:temp expl

data modify storage mgs:signals on_explosion set value {}
data modify storage mgs:signals on_explosion.config set from entity @s data.config
data modify storage mgs:signals on_explosion.position set from entity @s Pos
data modify storage mgs:signals on_explosion.grenade set value true
function #mgs:signals/on_explosion

tag @e[tag=mgs.temp_shooter] remove mgs.temp_shooter

kill @s

