""" Per-box state objectives, the weapon catalog, the pool a game builds from it and the give of a result. """
# Imports
from stewbeet import Mem, write_load_file, write_versioned_function

from .....config.catalogs import PRIMARY_WEAPONS, SECONDARY_WEAPONS
from .....config.stats.keys import DUAL_WIELD, WEIGHT
from .....database.items import WEAPON_STATS
from ...objects.wallbuys.give import GUN_SLOTS
from .shared import MONKEY_BOMB_WEIGHT, PAIRS, RAY_GUN_DRY_PULLS, owned_gun_macro_cd


# Functions
def write_mystery_box_setup() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## Each box is an independent pull, so several can spin at once.
	write_load_file(f"""
# Shared by a box's interaction entity and its pull display.
scoreboard objectives add {ns}.mb.box dummy
# >0 spinning, <=0 ready window.
scoreboard objectives add {ns}.mb.anim dummy
# 1 when the buyer owns Timeslip (2x spin).
scoreboard objectives add {ns}.mb.timeslip dummy
# 1 when the pull ends in a box move (active box only, never during a Fire Sale).
scoreboard objectives add {ns}.mb.willmove dummy
# Stable player id, assigned on first pull. During a Fire Sale one player can run several pulls,
# so the buyer is stored per display (mb.buyer).
scoreboard objectives add {ns}.mb.pid dummy
scoreboard objectives add {ns}.mb.buyer dummy
# What the pull cost, for a refund: a Fire Sale changes the price while it spins.
scoreboard objectives add {ns}.mb.paid dummy
# Expiry tick of a player's look at a box.
scoreboard objectives add {ns}.mb.hover dummy
""")

	# The move animation uses the shared teddy bear loot table (mgs:zombies/roaming_bear, see roaming).

	## The catalog and the default pool are the pack's own data, rewritten at each load; a pool names weapons of the catalog by id.
	catalog: list[str] = []
	weights: dict[str, int] = {}
	for weapon in (*PRIMARY_WEAPONS, *SECONDARY_WEAPONS):
		pair: str = (
			f',{DUAL_WIELD}:{{name:{{text:"{weapon.display_name}",color:"gold"}},suffix:{{text:" Dual Wield"}},reserve:2}}'
			if weapon.item_id in PAIRS else ""
		)
		catalog.append(f'{weapon.item_id}:{{weapon_id:"{weapon.item_id}",magazine_id:"{weapon.magazine_id}"{pair}}}')
		weights[weapon.item_id] = WEAPON_STATS.get(weapon.item_id, {}).get("stats", {}).get(WEIGHT, 1) * (1 if pair else 2)
	catalog.append('monkey_bomb:{weapon_id:"monkey_bomb"}')
	weights["monkey_bomb"] = MONKEY_BOMB_WEIGHT
	default_pool: str = ",".join(f'{{weapon_id:"{weapon_id}",weight:{weight}}}' for weapon_id, weight in weights.items() if weight)
	even_pool: str = ",".join(f'{{weapon_id:"{weapon_id}",weight:1}}' for weapon_id, weight in weights.items() if weight)
	write_load_file(f"""
data modify storage {ns}:zombies mystery_box_catalog set value {{{",".join(catalog)}}}
data modify storage {ns}:zombies mystery_box_default_pool set value [{default_pool}]

# A world may hold a pool nobody edited, every weapon at 1: it takes the default one.
data modify storage {ns}:temp _mb_even_pool set value [{even_pool}]
execute store success score #mb_edited {ns}.data run data modify storage {ns}:temp _mb_even_pool set from storage {ns}:config zombies.mystery_box_pool
execute if score #mb_edited {ns}.data matches 0 run data remove storage {ns}:config zombies.mystery_box_pool

function {ns}:v{version}/zombies/mystery_box/ensure_random_block
""")

	## Run as the collecting player; the result carries the catalog entry.
	write_versioned_function("zombies/mystery_box/give_result", f"""
scoreboard players set #wb_price {ns}.data 0
execute if data storage {ns}:zombies mystery_box.result{{weapon_id:"monkey_bomb"}} run return run function {ns}:v{version}/zombies/wallbuys/give_tactical {{weapon_id:"monkey_bomb"}}

data modify storage {ns}:temp _wb_weapon set from storage {ns}:zombies mystery_box.result
data modify storage {ns}:temp _wb_weapon.name set from storage {ns}:zombies mystery_box.result.weapon_id
function {ns}:v{version}/zombies/wallbuys/process_purchase with storage {ns}:temp _wb_weapon
execute if data storage {ns}:zombies mystery_box.result.{DUAL_WIELD} run function {ns}:v{version}/zombies/mystery_box/give_pair with storage {ns}:zombies mystery_box.result

# The gun may be in hand already, and the actionbar reads the reserve of the last switch or reload.
function {ns}:v{version}/utils/copy_gun_data
function {ns}:v{version}/ammo/compute_reserve
""")

	## Whoever takes a shared pair may already own one, just refilled, or the gun alone, which gets its twin.
	slots: str = "\n".join(
		f"$execute if items entity @s hotbar.{slot} *[custom_data~{owned_gun_macro_cd(ns)}] run return run function {ns}:v{version}/zombies/mystery_box/pair_slot {{slot:{slot}}}"
		for slot in GUN_SLOTS
	)
	write_versioned_function("zombies/mystery_box/give_pair", f"""
$execute if items entity @s hotbar.* *[custom_data~{{{ns}:{{stats:{{base_weapon:"$(weapon_id)",{DUAL_WIELD}:{{}}}}}}}}] run return 0
{slots}
""")
	write_versioned_function("zombies/mystery_box/pair_slot", f"""
$item modify entity @s hotbar.$(slot) {{type:"minecraft:copy_custom_data",source:{{type:"minecraft:storage",source:"{ns}:zombies"}},ops:[{{source:"mystery_box.result.{DUAL_WIELD}",target:"{ns}.stats.{DUAL_WIELD}",op:"replace"}}]}}
$function {ns}:v{version}/dual_wield/add_suffix {{slot:"hotbar.$(slot)"}}
$function {ns}:v{version}/zombies/inventory/scale_magazine_slot {{slot:"inventory.$(slot)",index:$(slot),remaining_multiplier:1}}
$function {ns}:v{version}/zombies/bonus/reload_weapon_slot {{slot:"hotbar.$(slot)"}}
""")

	## The weights a map gives its weapons, from `_mb_map` into `_mb_src`: its own pool, else the one of the operators, else the default one.
	write_versioned_function("zombies/mystery_box/read_pool", f"""
data modify storage {ns}:temp _mb_src set from storage {ns}:zombies mystery_box_default_pool
data modify storage {ns}:temp _mb_src set from storage {ns}:config zombies.mystery_box_pool
function {ns}:v{version}/zombies/mystery_box/leave_out_walls
data modify storage {ns}:temp _mb_src set from storage {ns}:temp _mb_map.mystery_box_pool
data remove storage {ns}:temp _mb_map
""")
	write_versioned_function("zombies/mystery_box/leave_out_walls", f"""
execute unless data storage {ns}:temp _mb_map.wallbuys[0] run return 0

function {ns}:v{version}/zombies/mystery_box/leave_out_gun with storage {ns}:temp _mb_map.wallbuys[0]
data remove storage {ns}:temp _mb_map.wallbuys[0]
function {ns}:v{version}/zombies/mystery_box/leave_out_walls
""")
	## A gun sold on a wall is no surprise, two of them are.
	write_versioned_function("zombies/mystery_box/leave_out_gun", f"""
$execute unless data storage {ns}:zombies mystery_box_catalog.$(weapon_id).{DUAL_WIELD} run data modify storage {ns}:temp _mb_src[{{weapon_id:"$(weapon_id)"}}].weight set value 0
""")

	## Built once per game, before `#mgs:zombies/register_mystery_box_item` appends to it. Weight 0 and ids missing from the catalog are left out.
	write_versioned_function("zombies/mystery_box/build_pool", f"""
function {ns}:v{version}/zombies/mystery_box/ensure_random_block
data modify storage {ns}:zombies mystery_box_pool set value []
data modify storage {ns}:zombies mystery_box_weights set value []
scoreboard players set #mb_ray_index {ns}.data -1
data modify storage {ns}:temp _mb_map set from storage {ns}:zombies game.map
function {ns}:v{version}/zombies/mystery_box/read_pool
function {ns}:v{version}/zombies/mystery_box/build_pool_next
""")
	write_versioned_function("zombies/mystery_box/build_pool_next", f"""
execute unless data storage {ns}:temp _mb_src[0] run return 0

execute store result score #mb_w {ns}.data run data get storage {ns}:temp _mb_src[0].weight
execute if score #mb_w {ns}.data matches 1.. run function {ns}:v{version}/zombies/mystery_box/build_pool_add with storage {ns}:temp _mb_src[0]

data remove storage {ns}:temp _mb_src[0]
function {ns}:v{version}/zombies/mystery_box/build_pool_next
""")
	write_versioned_function("zombies/mystery_box/build_pool_add", f"""
$execute unless data storage {ns}:zombies mystery_box_catalog.$(weapon_id) run return fail

$data modify storage {ns}:temp _mb_id set value "$(weapon_id)"
execute if data storage {ns}:temp {{_mb_id:"ray_gun"}} store result score #mb_ray_index {ns}.data run data get storage {ns}:zombies mystery_box_pool
execute if data storage {ns}:temp {{_mb_id:"ray_gun"}} run scoreboard players operation #mb_ray_weight {ns}.data = #mb_w {ns}.data
$data modify storage {ns}:zombies mystery_box_pool append from storage {ns}:zombies mystery_box_catalog.$(weapon_id)
data modify storage {ns}:zombies mystery_box_weights append value 0
execute store result storage {ns}:zombies mystery_box_weights[-1] int 1 run scoreboard players get #mb_w {ns}.data
""")

	## The Ray Gun's weight doubles after dry pulls, before round 25; a pool without it has nothing to weigh.
	write_versioned_function("zombies/mystery_box/weigh_ray_gun", f"""
execute if score #mb_ray_index {ns}.data matches ..-1 run return 0

scoreboard players operation #mb_w {ns}.data = #mb_ray_weight {ns}.data
execute if score #zb_round {ns}.data matches ..24 if score #mb_dry_ray_gun {ns}.data matches {RAY_GUN_DRY_PULLS + 1}.. run scoreboard players operation #mb_w {ns}.data += #mb_ray_weight {ns}.data
execute store result storage {ns}:temp _mb_ray.i int 1 run scoreboard players get #mb_ray_index {ns}.data
execute store result storage {ns}:temp _mb_ray.w int 1 run scoreboard players get #mb_w {ns}.data
function {ns}:v{version}/zombies/mystery_box/weigh_ray_gun_at with storage {ns}:temp _mb_ray
""")
	write_versioned_function("zombies/mystery_box/weigh_ray_gun_at", f"$data modify storage {ns}:zombies mystery_box_weights[$(i)] set value $(w)")

