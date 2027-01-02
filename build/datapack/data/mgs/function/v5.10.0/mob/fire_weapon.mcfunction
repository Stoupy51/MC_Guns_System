
#> mgs:v5.10.0/mob/fire_weapon
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/mob/attack [ at @s ]
#

execute store result score @s mgs.cooldown run data get storage mgs:gun all.stats.cooldown

# A launcher holds one round: it reloads after each shot.
execute store result score #mob_capacity mgs.data run data get storage mgs:gun all.stats.capacity
execute if score #mob_capacity mgs.data matches 1 if data storage mgs:gun all.stats.reload_time store result score @s mgs.cooldown run data get storage mgs:gun all.stats.reload_time

scoreboard players set #bullets_to_fire mgs.data 1
execute if data storage mgs:gun all.stats.pellet_count store result score #bullets_to_fire mgs.data run data get storage mgs:gun all.stats.pellet_count

execute if data storage mgs:gun all.stats.grenade_type run return run function mgs:v5.10.0/grenade/throw

# Weapons with projectile config fire slow projectiles instead of a raycast.
execute if data storage mgs:gun all.stats.proj_speed run return run function mgs:v5.10.0/projectile/summon_loop

function mgs:v5.10.0/mob/shoot

execute if data storage mgs:gun all.sounds.fire run function mgs:v5.10.0/mob/fire_sound with storage mgs:gun all.sounds

# Weapon data in mgs:signals.
data modify storage mgs:signals on_shoot set value {}
data modify storage mgs:signals on_shoot.weapon set from storage mgs:gun all
function #mgs:signals/on_shoot

