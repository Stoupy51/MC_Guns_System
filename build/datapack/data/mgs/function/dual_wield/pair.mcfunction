
#> mgs:dual_wield/pair
#
# @within	(public)
#

# Run as a player holding a gun in each hand: the one of the off hand becomes the twin of the other.
execute unless items entity @s weapon.mainhand *[custom_data~{mgs:{gun:true}}] run return fail
execute unless items entity @s weapon.offhand *[custom_data~{mgs:{gun:true}}] run return fail

function mgs:v5.4.5/utils/copy_gun_data
item replace entity B5-0-0-0-3 contents from entity @s weapon.offhand
data modify storage mgs:gun all.stats.dual_wield set value {}
data modify storage mgs:gun all.stats.dual_wield.name set from entity B5-0-0-0-3 item.components."minecraft:item_name"
data modify storage mgs:gun all.stats.dual_wield.model set from entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.stats.models.normal
data modify storage mgs:gun all.stats.dual_wield.stats set from entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.stats
data modify storage mgs:gun all.stats.dual_wield.sounds set from entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.sounds
item modify entity @s weapon.mainhand mgs:v5.4.5/update_stats
item replace entity @s weapon.offhand with minecraft:air

