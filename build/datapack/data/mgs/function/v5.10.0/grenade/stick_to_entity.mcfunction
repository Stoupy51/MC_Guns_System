
#> mgs:v5.10.0/grenade/stick_to_entity
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/tick_stuck
#

scoreboard players set #stuck_target mgs.data 0

# The one it touches: its hitbox meets both boxes, which only share a tenth of a block around the grenade. Else the nearest, if it just stepped away.
execute positioned ~-0.05 ~-0.05 ~-0.05 as @e[type=!#mgs:ignore,tag=!mgs.grenade,tag=!mgs.slow_bullet,tag=!global.ignore.kill,tag=!global.ignore,nbt=!{Invulnerable:true},dx=0,dy=0,dz=0] positioned ~-0.9 ~-0.9 ~-0.9 if entity @s[dx=0,dy=0,dz=0] run function mgs:v5.10.0/grenade/pair_with_grenade
execute if score #stuck_target mgs.data matches 0 positioned ~ ~-1 ~ as @n[type=!#mgs:ignore,tag=!mgs.grenade,tag=!mgs.slow_bullet,tag=!global.ignore.kill,tag=!global.ignore,nbt=!{Invulnerable:true},distance=..2] run function mgs:v5.10.0/grenade/pair_with_grenade
execute if score #stuck_target mgs.data matches 0 run return run tag @s remove mgs.stuck_to_entity

scoreboard players operation @s mgs.stuck_id = #stuck_target mgs.data

# Where it hit, from the feet of its target.
execute at @s summon minecraft:marker run function mgs:v5.10.0/shared/probe_pos
execute store result score #stuck_x mgs.data run data get storage mgs:temp _probe_pos[0] 1000
execute store result score #stuck_y mgs.data run data get storage mgs:temp _probe_pos[1] 1000
execute store result score #stuck_z mgs.data run data get storage mgs:temp _probe_pos[2] 1000
execute store result entity @s data.stuck_at.x double 0.001 run scoreboard players operation #stuck_x mgs.data -= #target_x mgs.data
execute store result entity @s data.stuck_at.y double 0.001 run scoreboard players operation #stuck_y mgs.data -= #target_y mgs.data
execute store result entity @s data.stuck_at.z double 0.001 run scoreboard players operation #stuck_z mgs.data -= #target_z mgs.data

