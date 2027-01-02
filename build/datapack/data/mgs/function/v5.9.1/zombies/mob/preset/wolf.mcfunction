
#> mgs:v5.9.1/zombies/mob/preset/wolf
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/zombies/mob/preset
#

data merge entity @s {HasVisualFire:true}
attribute @s minecraft:attack_damage base set 7.0
attribute @s minecraft:knockback_resistance base set 1024
attribute @s minecraft:scale base set 1.5

data modify entity @s variant set value "mgs:hellhound"
schedule function mgs:v5.9.1/zombies/hounds/burn 2t

