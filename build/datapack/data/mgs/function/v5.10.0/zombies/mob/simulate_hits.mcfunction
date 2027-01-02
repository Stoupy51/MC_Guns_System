
#> mgs:v5.10.0/zombies/mob/simulate_hits
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mob/setup
#

execute unless items entity @s weapon.mainhand * run item replace entity @s weapon.mainhand with minecraft:stone[item_model="minecraft:air"]
execute if items entity @s weapon.mainhand *[enchantments={}] run item modify entity @s weapon.mainhand {"type":"minecraft:set_components","components":{"minecraft:enchantment_glint_override":false}}
item modify entity @s weapon.mainhand {"type":"minecraft:set_enchantments","enchantments":{"mgs:simulated_hit":1},"add":true}

