
#> mgs:v5.10.0/lobby/practice/feedback
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/practice/hit [ as @p[tag=...] ]
#			mgs:v5.10.0/lobby/practice/direct [ at @n[type=minecraft:mannequin,tag=mgs.dummy,distance=..2] & as @p[tag=...] ]
#

scoreboard players operation @s mgs.range_dmg = #range_sum mgs.data
scoreboard players operation @s mgs.range_m = #raycast_distance mgs.data
scoreboard players add @s mgs.range_m 50
scoreboard players operation @s mgs.range_m /= #100 mgs.data
scoreboard players set @s mgs.ab_force 1
particle minecraft:crit ~ ~1 ~ 0.22 0.5 0.22 0.1 15 force @s
execute at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 0.6 1.5

