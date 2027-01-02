
#> mgs:dual_wield/pair
#
# @within	(public)
#

# Run as a player holding a gun in each hand: the one of the off hand becomes the twin of the other.
execute unless items entity @s weapon.mainhand *[custom_data~{mgs:{gun:true}}] run return fail
execute unless items entity @s weapon.offhand *[custom_data~{mgs:{gun:true}}] run return fail

item replace entity B5-0-0-0-3 contents from entity @s weapon.offhand
function mgs:v5.10.0/dual_wield/read_twin
function mgs:v5.10.0/dual_wield/add_twin
item replace entity @s weapon.offhand with minecraft:air

