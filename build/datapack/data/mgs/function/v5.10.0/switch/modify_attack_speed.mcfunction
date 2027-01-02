
#> mgs:v5.10.0/switch/modify_attack_speed
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/switch/sync_attack_speed_with_cooldown
#

item replace entity @s contents from entity @p[tag=mgs.to_modify] weapon.mainhand

execute unless data entity @s item.components."minecraft:attribute_modifiers" run data modify entity @s item.components."minecraft:attribute_modifiers" set value []
execute unless data entity @s item.components."minecraft:attribute_modifiers"[{"type":"minecraft:attack_speed"}] run data modify entity @s item.components."minecraft:attribute_modifiers" append value {"type":"attack_speed","amount":0.0d,"operation":"add_value","slot":"mainhand","id":"minecraft:base_attack_speed"}
execute store result entity @s item.components."minecraft:attribute_modifiers"[{"type":"minecraft:attack_speed"}].amount double 0.001 run scoreboard players get #attack_speed mgs.data

# This overwrites the whole component: enchantments stay hidden, for the empty-named mgs:left_click, and lines stay whole.
data modify entity @s item.components."minecraft:tooltip_display" set value {"split_lines":false,"hide_tooltip":false,"hidden_components":["minecraft:attribute_modifiers","minecraft:enchantments"]}

item replace entity @p[tag=mgs.to_modify] weapon.mainhand from entity @s contents

kill @s

