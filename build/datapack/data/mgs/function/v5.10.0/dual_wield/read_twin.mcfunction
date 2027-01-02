
#> mgs:v5.10.0/dual_wield/read_twin
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:dual_wield/pair
#			mgs:dual_wield/give
#

data modify storage mgs:temp twin_gun set value {}
data modify storage mgs:temp twin_gun.name set from entity B5-0-0-0-3 item.components."minecraft:item_name"
data modify storage mgs:temp twin_gun.model set from entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.stats.models.normal
data modify storage mgs:temp twin_gun.stats set from entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.stats
data modify storage mgs:temp twin_gun.sounds set from entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.sounds
data modify storage mgs:temp twin_gun.remaining_bullets set from storage mgs:temp twin_gun.stats.remaining_bullets
data remove storage mgs:temp twin_gun.stats.dual_wield

