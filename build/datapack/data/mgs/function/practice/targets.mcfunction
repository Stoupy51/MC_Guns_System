
#> mgs:practice/targets
#
# @within	(public)
#

scoreboard players operation #range_tick mgs.data = #total_tick mgs.data
scoreboard players operation #range_tick mgs.data %= #20 mgs.data
execute unless score #range_tick mgs.data matches 0 run return 0
execute unless entity @a[x=-57,y=68,z=-4,dx=40,dy=6,dz=7] run return run kill @e[tag=mgs.range,distance=..72]
execute unless entity @e[type=minecraft:mannequin,tag=mgs.dummy,distance=..72] run function mgs:v5.10.0/lobby/practice/spawn

