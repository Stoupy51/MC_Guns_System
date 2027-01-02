
#> mgs:v5.10.0/projectile/init
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/projectile/summon [ anchored eyes & positioned ^-0.3 ^-0.2 ^0.69 & facing ^0.3 ^0.2 ^10 ]
#			mgs:v5.10.0/projectile/summon [ anchored eyes & positioned ^0.3 ^-0.2 ^0.69 & facing ^-0.3 ^0.2 ^10 ]
#			mgs:v5.10.0/projectile/summon [ anchored eyes & positioned ^ ^ ^0.69 ]
#			mgs:v5.10.0/projectile/summon [ anchored eyes & positioned ^ ^ ^ ]
#

tag @s add mgs.slow_bullet
execute if score #practice mgs.data matches 1 run tag @s add mgs.practice
execute if score #practice mgs.data matches 1 run data modify entity @s data.origin set from entity @s Pos

# For damage attribution.
data modify entity @s data.shooter set from entity @n[tag=mgs.ticking] UUID
execute if entity @n[tag=mgs.ticking,tag=mgs.mission_enemy] run tag @s add mgs.enemy_shot

data modify entity @s data.config set from storage mgs:temp proj

# The Ray Gun has no projectile model.
execute store success score #is_ray_gun mgs.data if data entity @s data.config{base_weapon:"ray_gun"}
execute if score #is_ray_gun mgs.data matches 0 run function mgs:v5.10.0/projectile/set_model with entity @s data.config

execute store result score @s mgs.data run data get storage mgs:temp proj.proj_lifetime

# From the look direction, then back.
function mgs:v5.10.0/shared/calc_velocity

