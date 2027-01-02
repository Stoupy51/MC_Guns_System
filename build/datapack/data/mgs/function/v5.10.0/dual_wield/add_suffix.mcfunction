
#> mgs:v5.10.0/dual_wield/add_suffix
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/pair_slot {slot:"hotbar.$(slot)"}
#			mgs:v5.10.0/zombies/mystery_box/show_pair {slot:"contents"}
#			mgs:v5.10.0/zombies/pap/apply_to_slot {slot:"$(slot)"}
#
# @args		slot (string)
#

$item replace entity B5-0-0-0-3 contents from entity @s $(slot)
data modify storage mgs:temp pair_name set value {}
$data modify storage mgs:temp pair_name.slot set value "$(slot)"
data modify storage mgs:temp pair_name.name set from entity B5-0-0-0-3 item.components."minecraft:item_name"
execute unless data entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.stats.pap_level run data modify storage mgs:temp pair_name.name.extra append from entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.stats.dual_wield.suffix
execute if data entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.stats.pap_level run data modify storage mgs:temp pair_name.name.extra insert -2 from entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.stats.dual_wield.suffix
function mgs:v5.10.0/dual_wield/set_name with storage mgs:temp pair_name

