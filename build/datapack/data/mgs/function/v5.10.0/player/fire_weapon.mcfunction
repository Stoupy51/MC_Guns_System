
#> mgs:v5.10.0/player/fire_weapon
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/right_click
#

execute unless score #shot_hand mgs.data matches 2 store success score #shot_hand mgs.data if data storage mgs:gun all.stats.dual_wield
execute if score #shot_hand mgs.data matches 1 run function mgs:v5.10.0/dual_wield/right_shot
execute if score #shot_hand mgs.data matches 2 run item modify entity @s weapon.offhand {type:"minecraft:set_components",components:{"minecraft:repair_cost":2}}


# Shader: muzzle flash, skipped for grenades. The post effect lights the scene from its viewer's camera,
# so only the shooter gets it; other players see a flash particle at the muzzle.
execute store success score #has_pap_level mgs.data if data storage mgs:gun all.stats.pap_level
execute if score #has_pap_level mgs.data matches 1 unless data storage mgs:gun all.stats.grenade_type run function mgs:v5.10.0/player/apply_pap_flash
execute if score #has_pap_level mgs.data matches 0 unless data storage mgs:gun all.stats.grenade_type run function mgs:v5.10.0/player/apply_flash

execute if data storage mgs:gun all.stats.pellet_count store result score #bullets_to_fire mgs.data run data get storage mgs:gun all.stats.pellet_count

# Only the first 3 entities hit by a shot (all pellets) bleed, against lag when piercing a horde.
scoreboard players set #hit_particles_left mgs.data 3

execute if data storage mgs:gun all.stats.grenade_type run return run function mgs:v5.10.0/grenade/throw

# Weapons with projectile config fire slow projectiles instead of a raycast.
execute if data storage mgs:gun all.stats.proj_speed run return run function mgs:v5.10.0/projectile/summon_loop

function mgs:v5.10.0/player/shoot

