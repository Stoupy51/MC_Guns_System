
#> mgs:dual_wield/give
#
# @within	string in mgs:dual_wield/give {right:"deagle",left:"m1911"}
#
# @args		left (string)
#			right (string)
#

# Run as a player: /function mgs:dual_wield/give {right:"deagle",left:"m1911"}
$loot replace entity B5-0-0-0-3 contents loot mgs:i/$(left)
$execute unless items entity B5-0-0-0-3 contents *[custom_data~{mgs:{gun:true}}] run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.not_a_gun","fallback":"Not a gun: ","color":"red"},{"text":"$(left)","color":"yellow"}]
function mgs:v5.10.0/dual_wield/read_twin
$loot replace entity B5-0-0-0-3 contents loot mgs:i/$(right)
$execute unless items entity B5-0-0-0-3 contents *[custom_data~{mgs:{gun:true}}] run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.not_a_gun","fallback":"Not a gun: ","color":"red"},{"text":"$(right)","color":"yellow"}]
$execute if score @s mgs.zb.in_game matches 1 run return run function mgs:v5.10.0/dual_wield/give_zombies {right:"$(right)"}

data modify storage mgs:temp _give set value {}
data modify storage mgs:temp _give.Item set from entity B5-0-0-0-3 item
data modify storage mgs:temp _give.Item.components."minecraft:custom_data".mgs.stats.dual_wield set from storage mgs:temp twin_gun
data modify storage mgs:temp _give.Owner set from entity @s UUID
execute at @s run function mgs:v5.10.0/shared/drops/give_item with storage mgs:temp _give

