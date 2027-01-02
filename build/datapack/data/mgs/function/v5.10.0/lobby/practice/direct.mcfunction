
#> mgs:v5.10.0/lobby/practice/direct
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/practice/blast
#

scoreboard players set $math.isqrt.x bs.in 0

execute store result score #delta mgs.data run data get entity @s Pos[0] 100
execute store result score #start mgs.data run data get entity @s data.origin[0] 100
scoreboard players operation #delta mgs.data -= #start mgs.data
scoreboard players operation #delta mgs.data *= #delta mgs.data
scoreboard players operation $math.isqrt.x bs.in += #delta mgs.data

execute store result score #delta mgs.data run data get entity @s Pos[1] 100
execute store result score #start mgs.data run data get entity @s data.origin[1] 100
scoreboard players operation #delta mgs.data -= #start mgs.data
scoreboard players operation #delta mgs.data *= #delta mgs.data
scoreboard players operation $math.isqrt.x bs.in += #delta mgs.data

execute store result score #delta mgs.data run data get entity @s Pos[2] 100
execute store result score #start mgs.data run data get entity @s data.origin[2] 100
scoreboard players operation #delta mgs.data -= #start mgs.data
scoreboard players operation #delta mgs.data *= #delta mgs.data
scoreboard players operation $math.isqrt.x bs.in += #delta mgs.data
function #bs.math:isqrt
scoreboard players operation #raycast_distance mgs.data = $math.isqrt bs.out
# The muzzle starts 69 cm ahead of the shooter's eyes.
scoreboard players add #raycast_distance mgs.data 69
execute store result score #range_sum mgs.data run data get entity @s data.config.damage 10
function mgs:v5.10.0/projectile/tag_shooter
execute at @n[type=minecraft:mannequin,tag=mgs.dummy,distance=..2] as @p[tag=mgs.temp_shooter,tag=mgs.practice] run function mgs:v5.10.0/lobby/practice/feedback
tag @a[tag=mgs.temp_shooter] remove mgs.temp_shooter

