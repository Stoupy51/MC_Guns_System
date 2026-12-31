
#> mgs:v5.8.2/lobby/practice/blast
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/projectile/explode
#

particle minecraft:explosion ~ ~ ~ 0 0 0 0 1 force @a[tag=mgs.practice,distance=..80]
execute if entity @n[type=minecraft:mannequin,tag=mgs.dummy,distance=..2] run function mgs:v5.8.2/lobby/practice/direct
function mgs:v5.8.2/projectile/delete

