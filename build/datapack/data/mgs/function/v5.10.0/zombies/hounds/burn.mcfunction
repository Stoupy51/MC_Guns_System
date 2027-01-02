
#> mgs:v5.10.0/zombies/hounds/burn
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mob/preset/wolf 2t [ scheduled ]
#			mgs:v5.10.0/zombies/hounds/burn 2t [ scheduled ]
#

execute unless entity @e[type=minecraft:wolf,tag=mgs.zombie_round] run return 0
execute at @e[type=minecraft:wolf,tag=mgs.zombie_round] run particle minecraft:flame ~ ~0.8 ~ 0.3 0.3 0.3 0.02 1
execute at @e[type=minecraft:wolf,tag=mgs.zombie_round] run particle minecraft:smoke ~ ~1.1 ~ 0.25 0.2 0.25 0.02 1
schedule function mgs:v5.10.0/zombies/hounds/burn 2t

