
#> mgs:v5.10.0/grenade/pair_with_grenade
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/stick_to_entity [ positioned ~-0.05 ~-0.05 ~-0.05 & as @e[type=!#mgs:ignore,tag=!...,nbt=!{Invulnerable:true},dx=0,dy=0,dz=0] & positioned ~-0.9 ~-0.9 ~-0.9 ]
#			mgs:v5.10.0/grenade/stick_to_entity [ positioned ~ ~-1 ~ & as @n[type=!#mgs:ignore,tag=!...,nbt=!{Invulnerable:true},distance=..2] ]
#

execute if score #stuck_target mgs.data matches 1.. run return 0

# Every grenade on the same target shares its id.
execute unless score @s mgs.stuck_id matches 1.. store result score @s mgs.stuck_id run scoreboard players add #semtex_id mgs.data 1
scoreboard players operation #stuck_target mgs.data = @s mgs.stuck_id

execute at @s summon minecraft:marker run function mgs:v5.10.0/shared/probe_pos
execute store result score #target_x mgs.data run data get storage mgs:temp _probe_pos[0] 1000
execute store result score #target_y mgs.data run data get storage mgs:temp _probe_pos[1] 1000
execute store result score #target_z mgs.data run data get storage mgs:temp _probe_pos[2] 1000

