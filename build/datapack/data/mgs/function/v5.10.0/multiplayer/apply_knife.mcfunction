
#> mgs:v5.10.0/multiplayer/apply_knife
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/apply_class_dynamic with storage mgs:temp _knife
#
# @args		camo (string)
#

$loot replace entity @s hotbar.0 loot mgs:i/combat_knife$(camo)
execute if score @s mgs.mp.in_game matches 1 run item modify entity @s hotbar.0 {"type":"minecraft:set_attributes","modifiers":[{"attribute":"minecraft:attack_damage","id":"minecraft:base_attack_damage","amount":40,"operation":"add_value","slot":"mainhand"},{"attribute":"minecraft:attack_speed","id":"minecraft:base_attack_speed","amount":-2.5,"operation":"add_value","slot":"mainhand"},{"attribute":"minecraft:entity_interaction_range","id":"mgs:knife_range","amount":-1.0,"operation":"add_value","slot":"mainhand"}]}

