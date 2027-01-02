
#> mgs:v5.10.0/projectile/realistic_explosion
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/projectile/explode
#

scoreboard players operation #explosion_power realistic_explosion.data = #projectile_explosion_power mgs.config
execute if score #projectile_explosion_power mgs.config matches 1.. run scoreboard players set #falling_fire realistic_explosion.data 1
execute unless score #projectile_explosion_power mgs.config matches 1.. run scoreboard players set #falling_fire realistic_explosion.data 0
function realistic_explosion:explode

