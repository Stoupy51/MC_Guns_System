
#> mgs:v5.10.0/zombies/freeze_mob
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/freeze_world [ as @e[tag=mgs.zombie_round] ]
#

tag @s add mgs.zb_frozen_ai
data merge entity @s {NoAI:1b}

