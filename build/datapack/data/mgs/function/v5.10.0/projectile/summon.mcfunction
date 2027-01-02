
#> mgs:v5.10.0/projectile/summon
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/projectile/summon_loop
#

scoreboard players add #slow_bullet_count mgs.data 1

# Spread from the accuracy value.
function mgs:v5.10.0/raycast/accuracy/get_value

data modify storage mgs:temp proj set value {}
data modify storage mgs:temp proj.expl_damage set from storage mgs:gun all.stats.expl_damage
data modify storage mgs:temp proj.expl_decay set from storage mgs:gun all.stats.expl_decay
data modify storage mgs:temp proj.expl_radius set from storage mgs:gun all.stats.expl_radius
data modify storage mgs:temp proj.damage set from storage mgs:gun all.stats.damage
data modify storage mgs:temp proj.proj_gravity set from storage mgs:gun all.stats.proj_gravity
data modify storage mgs:temp proj.proj_speed set from storage mgs:gun all.stats.proj_speed
data modify storage mgs:temp proj.proj_lifetime set from storage mgs:gun all.stats.proj_lifetime
data modify storage mgs:temp proj.proj_model set from storage mgs:gun all.stats.proj_model
data modify storage mgs:temp proj.base_weapon set from storage mgs:gun all.stats.base_weapon
data modify storage mgs:temp proj.pap_level set from storage mgs:gun all.stats.pap_level

# At the muzzle, 0.69 ahead of the eyes, only when that spot is open, else at the eyes: flush against a wall the muzzle is inside it,
# and a projectile starting inside a block never registers an entry collision (bs.move sees it leave), so it went through thick walls.
# Each gun of a dual wield has its own muzzle, and aims at the point ten blocks down the crosshair.
execute if score #shot_hand mgs.data matches 1 anchored eyes positioned ^-0.3 ^-0.2 ^0.69 facing ^0.3 ^0.2 ^10 if block ~ ~ ~ #mgs:v5.10.0/projectile_pass_through summon item_display run return run function mgs:v5.10.0/projectile/init
execute if score #shot_hand mgs.data matches 2 anchored eyes positioned ^0.3 ^-0.2 ^0.69 facing ^-0.3 ^0.2 ^10 if block ~ ~ ~ #mgs:v5.10.0/projectile_pass_through summon item_display run return run function mgs:v5.10.0/projectile/init
execute anchored eyes positioned ^ ^ ^0.69 if block ~ ~ ~ #mgs:v5.10.0/projectile_pass_through summon item_display run return run function mgs:v5.10.0/projectile/init
execute anchored eyes positioned ^ ^ ^ summon item_display run function mgs:v5.10.0/projectile/init

