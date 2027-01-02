
#> mgs:v5.10.0/dual_wield/right_shot
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/fire_weapon
#

item modify entity @s weapon.mainhand {type:"minecraft:set_components",components:{"minecraft:repair_cost":2}}

# Two automatic guns shoot in turn: the twin waits for half the cooldown.
execute unless data storage mgs:gun all.stats{fire_mode:"auto"} run return 0
scoreboard players operation #half_way mgs.data = @s mgs.cooldown
scoreboard players operation #half_way mgs.data += #total_tick mgs.data
scoreboard players operation #half_way mgs.data /= #2 mgs.data
scoreboard players operation @s mgs.left_cooldown > #half_way mgs.data

