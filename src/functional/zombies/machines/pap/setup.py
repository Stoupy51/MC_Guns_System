""" Machine scoreboards, the scope and camo tables, placing each machine and its hover. """
# Imports
from stewbeet import (
	ItemModifier,
	JsonDict,
	McFunction,
	Mem,
	set_json_encoder,
	write_load_file,
	write_versioned_function,
)

from .....config.catalogs import SCOPE_VARIANTS
from .....database.camo import MATERIALS
from ...common import NEEDS_POWER, ZombiesCommon
from ..hitboxes import HITBOX_FORWARD, HITBOX_OFFSETS, listen_hitboxes, summon_hitbox
from .shared import PAP_MAXED, REPAP_SCOPE_PRICE


# Functions
def write_pap_setup() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# Copies the upgraded stats from temp storage back into the selected gun.
	pap_stats_modifier: JsonDict = {
		"type": "minecraft:copy_custom_data",
		"source": {"type": "minecraft:storage", "source": f"{ns}:temp"},
		"ops": [
			{"source": "_pap_extract.stats", "target": f"{ns}.stats", "op": "replace"},
			{"source": "_pap_extract.weapon", "target": f"{ns}.weapon", "op": "replace"},
		],
	}
	Mem.ctx.data[ns].item_modifiers[f"v{version}/zb_pap_apply_stats"] = set_json_encoder(ItemModifier(pap_stats_modifier), max_level=-1)

	write_load_file(f"""
scoreboard objectives add {ns}.zb.pap.id dummy
scoreboard objectives add {ns}.zb.pap.price dummy
scoreboard objectives add {ns}.zb.pap.power dummy
scoreboard objectives add {ns}.pap_anim dummy
# 1 when the starting player owns Timeslip (3x animation).
scoreboard objectives add {ns}.zb.pap.timeslip dummy

# For cleanup when the weapon is lost or collected.
scoreboard objectives add {ns}.zb.pap_s dummy
scoreboard objectives add {ns}.zb.pap_mid dummy
""")

	scope_data: McFunction = ""
	for base_weapon, suffixes in SCOPE_VARIANTS.items():
		entries: list[str] = []
		for suffix in suffixes:
			weapon_id = f"{base_weapon}{suffix}"
			entry = f'{{id:"{weapon_id}",model:"{ns}:{weapon_id}",zoom:"{ns}:{weapon_id}_zoom"'
			if suffix == "_3":
				entry += ",scope_level:3"
			elif suffix == "_4":
				entry += ",scope_level:4"
			entry += "}"
			entries.append(entry)
		scope_data += f'data modify storage {ns}:zombies scope_variants."{base_weapon}" set value [{",".join(entries)}]\n'
	write_load_file(scope_data)

	all_camos = list(MATERIALS.keys())
	all_camos_str = ",".join(f'"{c}"' for c in all_camos)
	write_load_file(f'data modify storage {ns}:zombies camo_variants._default set value [{all_camos_str}]')

	write_versioned_function("zombies/pap/setup", f"""
scoreboard players set #pap_counter {ns}.data 0
data modify storage {ns}:zombies pap_data set value {{}}
data modify storage {ns}:temp _pap_iter set from storage {ns}:zombies game.map.pap_machines
execute if data storage {ns}:temp _pap_iter[0] run function {ns}:v{version}/zombies/pap/setup_iter
""")

	hitboxes: str = "\n".join(f"execute at @n[tag={ns}.pap_new] run {summon_hitbox(f'^{side} ^ ^{HITBOX_FORWARD}')}" for side in HITBOX_OFFSETS)
	hitboxes += "\n" + listen_hitboxes({"on_right_click": "zombies/pap/on_right_click", "on_hover": "zombies/pap/on_hover"})
	write_versioned_function("zombies/pap/setup_iter", f"""
scoreboard players add #pap_counter {ns}.data 1

execute store result score #papx {ns}.data run data get storage {ns}:temp _pap_iter[0].pos[0]
execute store result score #papy {ns}.data run data get storage {ns}:temp _pap_iter[0].pos[1]
execute store result score #papz {ns}.data run data get storage {ns}:temp _pap_iter[0].pos[2]
scoreboard players operation #papx {ns}.data += #gm_base_x {ns}.data
scoreboard players operation #papy {ns}.data += #gm_base_y {ns}.data
scoreboard players operation #papz {ns}.data += #gm_base_z {ns}.data

execute store result storage {ns}:temp _pap_place.x int 1 run scoreboard players get #papx {ns}.data
execute store result storage {ns}:temp _pap_place.y int 1 run scoreboard players get #papy {ns}.data
execute store result storage {ns}:temp _pap_place.z int 1 run scoreboard players get #papz {ns}.data
data modify storage {ns}:temp _pap_place.rotation set from storage {ns}:temp _pap_iter[0].rotation

function {ns}:v{version}/zombies/pap/place_at with storage {ns}:temp _pap_place

scoreboard players operation @n[tag={ns}.pap_new] {ns}.zb.pap.id = #pap_counter {ns}.data
execute store result score @n[tag={ns}.pap_new] {ns}.zb.pap.price run data get storage {ns}:temp _pap_iter[0].price
execute store result score @n[tag={ns}.pap_new] {ns}.zb.pap.power run data get storage {ns}:temp _pap_iter[0].power

# -1 is idle.
scoreboard players set @n[tag={ns}.pap_new] {ns}.pap_anim -1

# netherite_block by default; maps can override display_item and item_model.
data modify storage {ns}:temp _pap_disp.tag set value "{ns}.pap_display"
data modify storage {ns}:temp _pap_disp.item_id set value ""
data modify storage {ns}:temp _pap_disp.item_model set value ""
data modify storage {ns}:temp _pap_disp.yaw set value 0.0
execute if data storage {ns}:temp _pap_iter[0].display_item run data modify storage {ns}:temp _pap_disp.item_id set from storage {ns}:temp _pap_iter[0].display_item
execute if data storage {ns}:temp _pap_iter[0].item_model run data modify storage {ns}:temp _pap_disp.item_model set from storage {ns}:temp _pap_iter[0].item_model
execute if data storage {ns}:temp _pap_disp{{item_id:""}} run data modify storage {ns}:temp _pap_disp.item_id set value "minecraft:netherite_block"
# A model of the map's own has no version without lights.
data modify storage {ns}:temp _pap_disp.unlit_model set from storage {ns}:temp _pap_disp.item_model
execute if data storage {ns}:temp _pap_disp{{item_model:""}} run data modify storage {ns}:temp _pap_disp merge value {{item_model:"{ns}:pack_a_punch",unlit_model:"{ns}:pack_a_punch_disabled"}}
execute if data storage {ns}:temp _pap_iter[0].rotation[0] run data modify storage {ns}:temp _pap_disp.yaw set from storage {ns}:temp _pap_iter[0].rotation[0]
execute as @n[tag={ns}.pap_new] at @s positioned ^ ^ ^-0.49 positioned ~ ~-0.4 ~ run function {ns}:v{version}/zombies/display/summon_machine_display with storage {ns}:temp _pap_disp

# The only unlinked display is the new one.
execute if score @n[tag={ns}.pap_new] {ns}.zb.pap.power matches 1 as @e[type=minecraft:item_display,tag={ns}.pap_display,tag=!{ns}.pap_linked] run function {ns}:v{version}/zombies/display/await_power with storage {ns}:temp _pap_disp
tag @e[type=minecraft:item_display,tag={ns}.pap_display] add {ns}.pap_linked

execute as @n[tag={ns}.pap_new] at @s run tp @s ~ ~2 ~
{hitboxes}
execute unless score @n[tag={ns}.pap_new] {ns}.zb.pap.power matches 1 at @n[tag={ns}.pap_new] run function {ns}:v{version}/zombies/waypoints/pack_a_punch

execute store result storage {ns}:temp _pap_store.id int 1 run scoreboard players get #pap_counter {ns}.data
data modify storage {ns}:temp _pap_store.name set value "Pack-a-Punch"
execute if data storage {ns}:temp _pap_iter[0].name run data modify storage {ns}:temp _pap_store.name set from storage {ns}:temp _pap_iter[0].name
data modify storage {ns}:temp _pap_store.display_tag set from storage {ns}:temp _pap_disp.tag
data modify storage {ns}:temp _pap_store.display_item_id set from storage {ns}:temp _pap_disp.item_id
data modify storage {ns}:temp _pap_store.display_item_model set from storage {ns}:temp _pap_disp.item_model
data modify storage {ns}:temp _pap_store.display_yaw set from storage {ns}:temp _pap_disp.yaw
function {ns}:v{version}/zombies/pap/store_data with storage {ns}:temp _pap_store

tag @n[tag={ns}.pap_new] remove {ns}.pap_new

data remove storage {ns}:temp _pap_iter[0]
execute if data storage {ns}:temp _pap_iter[0] run function {ns}:v{version}/zombies/pap/setup_iter
""")

	write_versioned_function("zombies/pap/place_at", f"""
$summon minecraft:interaction $(x) $(y) $(z) {{width:0f,height:0f,Rotation:$(rotation),Tags:["{ns}.pap_machine","{ns}.has_hitboxes","{ns}.zombies_entity","{ns}.pap_new"]}}
""")

	write_versioned_function("zombies/pap/store_data", f"""
$data modify storage {ns}:zombies pap_data."$(id)" set from storage {ns}:temp _pap_store
""")

	write_versioned_function("zombies/pap/lookup_machine", f"""
$data modify storage {ns}:temp _pap_machine set from storage {ns}:zombies pap_data."$(id)"
""")

	name: str = f'"⚙ ",{{"storage":"{ns}:temp","nbt":"_pap_machine.name","color":"gold","interpret":true}}'
	write_versioned_function("zombies/pap/on_hover", f"""
execute store result storage {ns}:temp _pap_hover.id int 1 run scoreboard players get @n[tag=bs.interaction.target] {ns}.zb.pap.id
function {ns}:v{version}/zombies/pap/lookup_machine with storage {ns}:temp _pap_hover
execute if score @n[tag=bs.interaction.target] {ns}.zb.pap.power matches 1 unless score #zb_power {ns}.data matches 1 run return run function {ns}:v{version}/zombies/pap/show_no_power
execute if items entity @s weapon.mainhand *[custom_data~{{{ns}:{{stats:{{{PAP_MAXED}:true}}}}}}] run return run function {ns}:v{version}/zombies/pap/show_reroll

execute store result score #pap_price {ns}.data run scoreboard players get @n[tag=bs.interaction.target] {ns}.zb.pap.price
execute if score #zb_bonfire_sale_timer {ns}.data matches 1.. run scoreboard players set #pap_price {ns}.data 1000
{ZombiesCommon.price_prompt(name, "#pap_price")}
""")
	write_versioned_function("zombies/pap/show_no_power", ZombiesCommon.closed_prompt(name, NEEDS_POWER))
	write_versioned_function("zombies/pap/show_reroll", f"""
scoreboard players set #pap_price {ns}.data {REPAP_SCOPE_PRICE}
{ZombiesCommon.price_prompt(name, "#pap_price", '{"text":"   New scope and camo","color":"gray"}')}
""")

