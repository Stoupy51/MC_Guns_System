
#> mgs:v5.10.0/dual_wield/draw
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#

# One moved elsewhere from the inventory screen goes away first.
clear @s *[custom_data~{mgs:{twin:true}}]

# The main gun lets the right click through to the twin, and stays still on a left click.
item modify entity @s weapon.mainhand {type:"minecraft:set_components",components:{"!minecraft:consumable":{},"!minecraft:food":{},"minecraft:attack_animation":{type:"none"}}}

data modify storage mgs:temp twin.name set from storage mgs:gun all.stats.dual_wield.name
data modify storage mgs:temp twin.model set from storage mgs:gun all.stats.models.normal
data modify storage mgs:temp twin.model set from storage mgs:gun all.stats.dual_wield.model
function mgs:v5.10.0/dual_wield/give_twin with storage mgs:temp twin

