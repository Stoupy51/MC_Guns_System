
#> mgs:v5.10.0/projectile/tag_shooter
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/projectile/explode
#			mgs:v5.10.0/grenade/move_semtex
#			mgs:v5.10.0/grenade/detonate_frag
#			mgs:v5.10.0/lobby/practice/direct
#

data modify storage mgs:temp expl.shooter_uuid set from entity @s data.shooter
scoreboard players set #found mgs.data 0
execute as @a run function mgs:v5.10.0/projectile/match_shooter
execute if score #found mgs.data matches 0 as @e[tag=mgs.armed] run function mgs:v5.10.0/projectile/match_shooter

