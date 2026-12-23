""" Placing the bought item and its magazine into the right slot. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....core.feedback import ZombiesFeedback
from ....helpers import MGS_TAG
from ...common import ZombiesCommon

# Constants
GUN_SLOTS: tuple[int, ...] = (1, 2, 3)
""" Hotbar slots of the guns, the third one for Mule Kick. The magazine of `hotbar.N` is in `inventory.N`. """


# Functions
def write_wallbuy_give() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	gun_cd: str = ZombiesCommon.gun_cd(ns)
	mag_cd: str = "{" + ns + ":{magazine:true}}"

	write_versioned_function("zombies/wallbuys/lookup_weapon", f"""
$data modify storage {ns}:temp _wb_weapon set from storage {ns}:zombies wallbuy_data."$(id)"
""")

	write_versioned_function("zombies/wallbuys/get_display_name", f"""
data modify storage {ns}:temp _wb_display_name set from storage {ns}:temp _wb_weapon.item_name

# A custom map name wins.
execute unless data storage {ns}:temp _wb_weapon{{name:""}} if data storage {ns}:temp _wb_weapon.name run data modify storage {ns}:temp _wb_display_name set from storage {ns}:temp _wb_weapon.name
""")

	empty_slots: str = "\n".join(
		f"$execute if score #wb_purchase_done {ns}.data matches 0 unless items entity @s hotbar.{slot} *[custom_data~{gun_cd}] unless score @s {ns}.zb.pap_s matches {slot}"
		f"{f' if score @s {ns}.zb.perk.mule_kick matches 1..' if slot == 3 else ''} run {slot_call('give_to_slot', slot)}"
		for slot in GUN_SLOTS
	)
	write_versioned_function("zombies/wallbuys/process_purchase", f"""
scoreboard players set #wb_purchase_done {ns}.data 0
scoreboard players set #wb_purchase_mode {ns}.data 0

# A refill of the same weapon first, so it is never duplicated.
function {ns}:v{version}/zombies/wallbuys/try_refill_owned with storage {ns}:temp _wb_weapon

# Then the first empty gun slot. A gun in the Pack-a-Punch keeps its own: it comes back there.
{empty_slots}

# Then the selected gun slot.
execute if score #wb_purchase_done {ns}.data matches 0 run function {ns}:v{version}/zombies/wallbuys/replace_selected with storage {ns}:temp _wb_weapon
""")

	write_versioned_function("zombies/wallbuys/give_to_slot", f"""
$loot replace entity @s hotbar.$(slot) loot {ns}:i/$(weapon_id)

scoreboard players set #wb_mag_given {ns}.data 0
$execute store success score #wb_mag_given {ns}.data run loot replace entity @s inventory.$(slot) loot {ns}:i/$(magazine_id)
$execute if score #wb_mag_given {ns}.data matches 0 run item replace entity @s inventory.$(slot) with air

$function {ns}:v{version}/zombies/inventory/apply_slot_tag {{slot:"hotbar.$(slot)",group:"hotbar",index:$(slot)}}
$execute if score #wb_mag_given {ns}.data matches 1 run function {ns}:v{version}/zombies/inventory/apply_slot_tag {{slot:"inventory.$(slot)",group:"inventory",index:$(slot)}}
$execute if score #wb_mag_given {ns}.data matches 1 run function {ns}:v{version}/zombies/inventory/scale_magazine_slot {{slot:"inventory.$(slot)",index:$(slot),remaining_multiplier:1}}

$function {ns}:v{version}/zombies/bonus/reload_weapon_slot {{slot:"hotbar.$(slot)"}}

scoreboard players set #wb_purchase_done {ns}.data 1
scoreboard players set #wb_purchase_mode {ns}.data 1
""")

	write_versioned_function("zombies/wallbuys/try_refill_owned", "\n".join(f"""
$function {ns}:v{version}/zombies/wallbuys/check_same_weapon_slot {{slot:{slot},weapon_id:"$(weapon_id)"}}
$execute if score #wb_same_weapon {ns}.data matches 1 run return run {slot_call("refill_owned", slot)}""" for slot in GUN_SLOTS))

	write_versioned_function("zombies/wallbuys/refill_owned", f"""
$function {ns}:v{version}/zombies/wallbuys/check_mag_not_full {{slot:"inventory.$(slot)"}}
scoreboard players set #wb_purchase_done {ns}.data 1
scoreboard players set #wb_purchase_mode {ns}.data 4
execute if score #wb_mag_not_full {ns}.data matches 0 run return 0

$execute unless items entity @s inventory.$(slot) *[custom_data~{mag_cd}] run function {ns}:v{version}/zombies/wallbuys/give_missing_mag {{slot:$(slot),magazine_id:"$(magazine_id)"}}
$function {ns}:v{version}/zombies/bonus/reload_weapon_slot {{slot:"hotbar.$(slot)"}}
$execute if items entity @s inventory.$(slot) *[custom_data~{mag_cd}] run function {ns}:v{version}/zombies/bonus/refill_magazine {{slot:"inventory.$(slot)"}}

$function {ns}:v{version}/zombies/inventory/apply_slot_tag {{slot:"hotbar.$(slot)",group:"hotbar",index:$(slot)}}
$execute if items entity @s inventory.$(slot) *[custom_data~{mag_cd}] run function {ns}:v{version}/zombies/inventory/apply_slot_tag {{slot:"inventory.$(slot)",group:"inventory",index:$(slot)}}
scoreboard players set #wb_purchase_mode {ns}.data 2
""")
	write_versioned_function("zombies/wallbuys/give_missing_mag", f"""
$loot replace entity @s inventory.$(slot) loot {ns}:i/$(magazine_id)
$execute if items entity @s inventory.$(slot) *[custom_data~{mag_cd}] run function {ns}:v{version}/zombies/inventory/scale_magazine_slot {{slot:"inventory.$(slot)",index:$(slot),remaining_multiplier:1}}
""")

	# Owning the gun makes it a refill, whatever the ammo: PaP tops every magazine up, so a full-mag gate would quote the buy price.
	write_versioned_function("zombies/wallbuys/compute_effective_price", f"scoreboard players set #wb_price_mode {ns}.data 0\n" + "\n".join(f"""
$function {ns}:v{version}/zombies/wallbuys/check_same_weapon_slot {{slot:{slot},weapon_id:"$(weapon_id)"}}
execute if score #wb_same_weapon {ns}.data matches 1 run return run function {ns}:v{version}/zombies/wallbuys/select_refill_price {{slot:{slot}}}""" for slot in GUN_SLOTS))

	write_versioned_function("zombies/wallbuys/select_refill_price", f"""
scoreboard players operation #wb_price {ns}.data = #wb_rfprice {ns}.data
scoreboard players set #wb_price_mode {ns}.data 1

# PaP refill price when pap_level > 0.
scoreboard players set #wb_pap_level {ns}.data 0
$execute store result score #wb_pap_level {ns}.data run data get entity @s Inventory[{{Slot:$(slot)b}}].components."minecraft:custom_data".{ns}.stats.pap_level
execute if score #wb_pap_level {ns}.data matches 1.. run scoreboard players operation #wb_price {ns}.data = #wb_rfpap {ns}.data
execute if score #wb_pap_level {ns}.data matches 1.. run scoreboard players set #wb_price_mode {ns}.data 2

# Nothing to top up: the hover says so rather than charging and refunding.
$function {ns}:v{version}/zombies/wallbuys/check_mag_not_full {{slot:"inventory.$(slot)"}}
execute if score #wb_mag_not_full {ns}.data matches 0 run scoreboard players set #wb_price_mode {ns}.data 3
""")

	write_versioned_function("zombies/wallbuys/set_hover_price_suffix", f"""
data modify storage {ns}:temp _wb_price_suffix set value ""
execute if score #wb_price_mode {ns}.data matches 1 run data modify storage {ns}:temp _wb_price_suffix set value " (Refill)"
execute if score #wb_price_mode {ns}.data matches 2 run data modify storage {ns}:temp _wb_price_suffix set value " (PAP Refill)"
execute if score #wb_price_mode {ns}.data matches 3 run data modify storage {ns}:temp _wb_price_suffix set value " (Ammo full)"
""")

	write_versioned_function("zombies/wallbuys/check_mag_not_full", f"""
# A missing paired magazine counts as not full.
scoreboard players set #wb_mag_not_full {ns}.data 1
$execute unless items entity @s $(slot) *[custom_data~{mag_cd}] run return 0

tag @s add {ns}.wb_reading_mag
$execute summon minecraft:item_display run function {ns}:v{version}/zombies/wallbuys/read_mag_state {{slot:"$(slot)"}}
tag @s remove {ns}.wb_reading_mag
execute if score #wb_mag_rem {ns}.data >= #wb_mag_cap {ns}.data run scoreboard players set #wb_mag_not_full {ns}.data 0
""")

	write_versioned_function("zombies/wallbuys/check_same_weapon_slot", f"""
scoreboard players set #wb_same_weapon {ns}.data 0
$execute store success score #wb_same_weapon {ns}.data run data get entity @s Inventory[{{Slot:$(slot)b}}].components."minecraft:custom_data".{ns}.$(weapon_id)
""")

	write_versioned_function("zombies/wallbuys/read_mag_state", f"""
$item replace entity @s contents from entity @p[tag={ns}.wb_reading_mag] $(slot)
execute store result score #wb_mag_rem {ns}.data run data get entity @s item.components."minecraft:custom_data".{ns}.stats.remaining_bullets
execute store result score #wb_mag_cap {ns}.data run data get entity @s item.components."minecraft:custom_data".{ns}.stats.capacity
kill @s
""")

	swaps: str = "\n".join(
		f"$execute if score #wb_sel {ns}.data matches {slot} if items entity @s hotbar.{slot} *[custom_data~{gun_cd}] run {slot_call('give_to_slot', slot)}"
		for slot in GUN_SLOTS
	)
	write_versioned_function("zombies/wallbuys/replace_selected", f"""
execute store result score #wb_sel {ns}.data run data get entity @s SelectedItemSlot
{swaps}
execute if score #wb_purchase_done {ns}.data matches 1 run return run scoreboard players set #wb_purchase_mode {ns}.data 3

scoreboard players operation @s {ns}.zb.points += #wb_price {ns}.data
function {ns}:v{version}/zombies/wallbuys/deny_hold_valid_slot
scoreboard players set #wb_purchase_mode {ns}.data -1
""")

	write_versioned_function("zombies/wallbuys/deny_hold_valid_slot", f"""
execute if score @s {ns}.zb.perk.mule_kick matches 1.. run tellraw @s [{MGS_TAG},{{"text":"Hold weapon slot 1, 2, or 3 to swap your current gun.","color":"red"}}]
execute unless score @s {ns}.zb.perk.mule_kick matches 1.. run tellraw @s [{MGS_TAG},{{"text":"Hold weapon slot 1 or 2 to swap your current gun.","color":"red"}}]
{ZombiesFeedback.zb_sound('deny')}
""")


def slot_call(function: str, slot: int) -> str:
	""" The macro call running a wall buy function on a gun slot, for the weapon in the arguments of the caller. """
	return f'function {Mem.ctx.project_id}:v{Mem.ctx.project_version}/zombies/wallbuys/{function} {{slot:{slot},weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}}'

