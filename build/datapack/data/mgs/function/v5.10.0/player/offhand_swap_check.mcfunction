
#> mgs:v5.10.0/player/offhand_swap_check
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#

# A gun in the offhand, its place empty or taken by its twin (see dual_wield).
execute unless items entity @s weapon.mainhand *[!custom_data~{mgs:{twin:true}}] if items entity @s weapon.offhand *[custom_data~{mgs:{gun:true}}] run function mgs:v5.10.0/player/swap_and_reload

execute if items entity @s weapon.mainhand *[repair_cost=1] run item modify entity @s weapon.mainhand {type:"minecraft:set_components",components:{"minecraft:repair_cost":0}}
execute if items entity @s weapon.mainhand *[repair_cost=2] run item modify entity @s weapon.mainhand {type:"minecraft:set_components",components:{"minecraft:repair_cost":1}}
execute if items entity @s weapon.offhand *[repair_cost=1] run item modify entity @s weapon.offhand {type:"minecraft:set_components",components:{"minecraft:repair_cost":0}}
execute if items entity @s weapon.offhand *[repair_cost=2] run item modify entity @s weapon.offhand {type:"minecraft:set_components",components:{"minecraft:repair_cost":1}}

