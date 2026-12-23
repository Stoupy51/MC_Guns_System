
#> mgs:v5.4.5/dual_wield/shoot
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/player/fire_weapon
#

scoreboard players set #shot_hand mgs.data 1
execute if score @s mgs.left_next matches 1 run scoreboard players set #shot_hand mgs.data 2
execute store success score @s mgs.left_next if score #shot_hand mgs.data matches 1
execute if score #shot_hand mgs.data matches 1 run return run item modify entity @s weapon.mainhand {type:"minecraft:set_components",components:{"minecraft:repair_cost":2}}
item modify entity @s weapon.offhand {type:"minecraft:set_components",components:{"minecraft:repair_cost":2}}

# The twin shoots with its own stats and sounds when it has some.
data modify storage mgs:gun twin set from storage mgs:gun all.stats.dual_wield
execute if data storage mgs:gun twin.stats run data modify storage mgs:gun all.stats set from storage mgs:gun twin.stats
execute if data storage mgs:gun twin.sounds run data modify storage mgs:gun all.sounds set from storage mgs:gun twin.sounds

