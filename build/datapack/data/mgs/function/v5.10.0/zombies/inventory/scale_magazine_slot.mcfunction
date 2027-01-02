
#> mgs:v5.10.0/zombies/inventory/scale_magazine_slot
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/inventory/give_starting_loadout {slot:"inventory.1",index:1,remaining_multiplier:0.5}
#			mgs:v5.10.0/zombies/mystery_box/pair_slot {slot:"inventory.$(slot)",index:$(slot),remaining_multiplier:1}
#			mgs:v5.10.0/zombies/wallbuys/give_to_slot {slot:"inventory.$(slot)",index:$(slot),remaining_multiplier:1}
#			mgs:v5.10.0/zombies/wallbuys/give_missing_mag {slot:"inventory.$(slot)",index:$(slot),remaining_multiplier:1}
#
# @args		index (int)
#			remaining_multiplier (double)
#			slot (string)
#

# inventory.N always pairs with hotbar.N.
$item replace entity B5-0-0-0-3 contents from entity @s hotbar.$(index)
data modify storage mgs:temp zb_gun set from entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.stats
execute store result score #zb_cap mgs.data run data get storage mgs:temp zb_gun.capacity 6
execute if data storage mgs:temp zb_gun.zombies_reserve store result score #zb_cap mgs.data run data get storage mgs:temp zb_gun.zombies_reserve
execute store result score #zb_guns mgs.data run data get storage mgs:temp zb_gun.dual_wield.reserve
execute if score #zb_guns mgs.data matches 1.. run scoreboard players operation #zb_cap mgs.data *= #zb_guns mgs.data

execute store result storage mgs:temp zb_item_stats.capacity int 1 run scoreboard players get #zb_cap mgs.data
$execute store result storage mgs:temp zb_item_stats.remaining_bullets int $(remaining_multiplier) run scoreboard players get #zb_cap mgs.data
$item modify entity @s $(slot) mgs:v5.10.0/zb_item_stats

# ammo reads remaining_bullets instead of the stack count.
$item modify entity @s $(slot) mgs:v5.10.0/zb_mark_converted

# Consumables counted ammo as the stack; it now lives in custom_data.
scoreboard players set #bullets mgs.data 1
$item modify entity @s $(slot) mgs:v5.10.0/set_consumable_count

data modify storage mgs:temp capacity set from storage mgs:temp zb_item_stats.capacity
execute store result score #bullets mgs.data run data get storage mgs:temp zb_item_stats.remaining_bullets
$function mgs:v5.10.0/ammo/modify_mag_lore {slot:"$(slot)"}

