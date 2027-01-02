
#> mgs:v5.10.0/zombies/pap/apply_to_slot
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/on_right_click with storage mgs:temp _pap
#			mgs:v5.10.0/zombies/pap/upgrade_core with storage mgs:temp _pap
#			mgs:v5.10.0/zombies/pap/free_scope_reroll with storage mgs:temp _pap
#
# @args		slot (unknown)
#

$item modify entity @s $(slot) mgs:v5.10.0/zb_pap_apply_stats
$data modify storage mgs:temp _pap_name_data.slot set value "$(slot)"
function mgs:v5.10.0/zombies/pap/set_item_name_with_level with storage mgs:temp _pap_name_data
$execute if data storage mgs:temp _pap_extract.stats.dual_wield.suffix run function mgs:v5.10.0/dual_wield/add_suffix {slot:"$(slot)"}
$execute if data storage mgs:temp _pap_extract.lore[0] run data modify storage mgs:temp _pap_apply_lore.slot set value "$(slot)"
execute if data storage mgs:temp _pap_extract.lore[0] run data modify storage mgs:temp _pap_apply_lore.lore set from storage mgs:temp _pap_extract.lore
execute if data storage mgs:temp _pap_extract.lore[0] run function mgs:v5.10.0/zombies/pap/set_item_lore with storage mgs:temp _pap_apply_lore

$data modify storage mgs:temp _pap_scope_model.slot set value "$(slot)"
data modify storage mgs:temp _pap_scope_model.model set from storage mgs:temp _pap_extract.stats.models.normal
function mgs:v5.10.0/zombies/pap/set_item_model_from_scope with storage mgs:temp _pap_scope_model

# The twin of a dual wield comes back with the new camo.
item replace entity @s weapon.offhand with minecraft:air

$function mgs:v5.10.0/zombies/bonus/reload_weapon_slot {slot:"$(slot)"}

