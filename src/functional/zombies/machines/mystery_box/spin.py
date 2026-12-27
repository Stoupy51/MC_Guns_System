""" The per-display spin: item cycling, the landing and the result baked onto the display. """
# Imports
from stewbeet import ItemModel, JsonDict, Mem, set_json_encoder, write_versioned_function

from .....config.stats.keys import DUAL_WIELD
from ....helpers import MGS_TAG
from ...common import ZombiesCommon
from .shared import PAIRS, PULL_DROP, PULL_RISE, box_offset, box_transformation, per_roll

# Constants
TWIN_OFFSET: tuple[float, float, float] = (0.3, -0.4, 0.3)
""" From a gun to its twin above the box, in blocks at the scale of the display. """


# Functions
def write_mystery_box_spin() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	deny_all_owned: str = ZombiesCommon.deny_cmd(ns, version, '{"text":"You already own all available Mystery Box weapons. Points refunded.","color":"yellow"}')

	## Each pull display advances on its own, so several boxes can spin at once.
	write_versioned_function("zombies/mystery_box/tick", f"""
# The moving bear display belongs to the move animation.
execute as @e[tag={ns}.mb_display,tag=!{ns}.mb_bear] at @s run function {ns}:v{version}/zombies/mystery_box/spin_tick_one

# Active box only, never during a Fire Sale.
execute if score #mb_move_timer {ns}.data matches 1.. run function {ns}:v{version}/zombies/mystery_box/move_anim_tick
""")

	## Run as a pull display, at it.
	write_versioned_function("zombies/mystery_box/spin_tick_one", f"""
function {ns}:v{version}/zombies/mystery_box/spin_step

# Timeslip: two steps a tick until the result.
execute if score @s {ns}.mb.timeslip matches 1 if score @s {ns}.mb.anim matches 1.. at @s run function {ns}:v{version}/zombies/mystery_box/spin_step
""")

	write_versioned_function("zombies/mystery_box/spin_step", f"""
scoreboard players remove @s {ns}.mb.anim 1

# Rises for 3 s as in Black Ops, slowly at both ends. Smoothed from here, not from its summon, or players would see it turn like its box.
execute if score @s {ns}.mb.anim matches 104 run data merge entity @s {{teleport_duration:3}}
execute if score @s {ns}.mb.anim matches 85..104 run function {ns}:v{version}/zombies/mystery_box/display_rise_slow
execute if score @s {ns}.mb.anim matches 55..84 run function {ns}:v{version}/zombies/mystery_box/display_rise_fast
execute if score @s {ns}.mb.anim matches 45..54 run function {ns}:v{version}/zombies/mystery_box/display_rise_slow

# Random items, slowing down in stages.
execute if score @s {ns}.mb.anim matches 1.. run function {ns}:v{version}/zombies/mystery_box/cycle_step_one

execute if score @s {ns}.mb.anim matches 0 run function {ns}:v{version}/zombies/mystery_box/show_result_one

# The pickup window ends at -150.
execute if score @s {ns}.mb.anim matches ..-150 run function {ns}:v{version}/zombies/mystery_box/reset_one
""")

	## Run as the display, paced by its anim timer.
	write_versioned_function("zombies/mystery_box/cycle_step_one", f"""
scoreboard players set #mb_elapsed {ns}.data 80
scoreboard players operation #mb_elapsed {ns}.data -= @s {ns}.mb.anim
scoreboard players set #mb_c2 {ns}.data 2
scoreboard players set #mb_c5 {ns}.data 5
scoreboard players set #mb_c8 {ns}.data 8

scoreboard players operation #mb_mod {ns}.data = #mb_elapsed {ns}.data
execute if score #mb_elapsed {ns}.data matches ..29 run scoreboard players operation #mb_mod {ns}.data %= #mb_c2 {ns}.data
execute if score #mb_elapsed {ns}.data matches ..29 if score #mb_mod {ns}.data matches 0 run function {ns}:v{version}/zombies/mystery_box/cycle_display_one

scoreboard players operation #mb_mod {ns}.data = #mb_elapsed {ns}.data
execute if score #mb_elapsed {ns}.data matches 30..49 run scoreboard players operation #mb_mod {ns}.data %= #mb_c5 {ns}.data
execute if score #mb_elapsed {ns}.data matches 30..49 if score #mb_mod {ns}.data matches 0 run function {ns}:v{version}/zombies/mystery_box/cycle_display_one

scoreboard players operation #mb_mod {ns}.data = #mb_elapsed {ns}.data
execute if score #mb_elapsed {ns}.data matches 50.. run scoreboard players operation #mb_mod {ns}.data %= #mb_c8 {ns}.data
execute if score #mb_elapsed {ns}.data matches 50.. if score #mb_mod {ns}.data matches 0 run function {ns}:v{version}/zombies/mystery_box/cycle_display_one
""")

	## Run as the display.
	write_versioned_function("zombies/mystery_box/cycle_display_one", f"""
data modify storage bs:in random.weighted_choice.options set from storage {ns}:zombies mystery_box_pool
data modify storage bs:in random.weighted_choice.weights set from storage {ns}:zombies mystery_box_weights
function #bs.random:weighted_choice
data modify storage {ns}:temp _mb_cycle_item set from storage bs:out random.weighted_choice
execute if data storage {ns}:temp _mb_cycle_item.weapon_id run function {ns}:v{version}/zombies/mystery_box/cycle_display_weapon_one with storage {ns}:temp _mb_cycle_item
execute unless data storage {ns}:temp _mb_cycle_item.weapon_id run data modify entity @s item set from storage {ns}:temp _mb_cycle_item.display_item
""")

	write_versioned_function("zombies/mystery_box/cycle_display_weapon_one", f"""
$loot replace entity @s contents loot {ns}:i/$(weapon_id)
""")

	## Run as the display, at the box.
	write_versioned_function("zombies/mystery_box/show_result_one", f"""
execute if score @s {ns}.mb.willmove matches 1 run return run function {ns}:v{version}/zombies/mystery_box/show_bear_result

# The result is picked and re-rolled as the buyer.
scoreboard players operation #this_buyer {ns}.data = @s {ns}.mb.buyer
data remove storage {ns}:zombies mystery_box.result
scoreboard players set #mb_owned {ns}.data 0
execute as @a[scores={{{ns}.zb.in_game=1}}] if score @s {ns}.mb.pid = #this_buyer {ns}.data run function {ns}:v{version}/zombies/mystery_box/pick_for_buyer

# Everything owned or an empty pool: refund and cancel.
execute if score #mb_owned {ns}.data matches 1 run function {ns}:v{version}/zombies/mystery_box/result_all_owned
execute if score #mb_owned {ns}.data matches 1 run return run function {ns}:v{version}/zombies/mystery_box/reset_one

# The result is baked onto the display for the collect.
execute if data storage {ns}:zombies mystery_box.result.weapon_id run function {ns}:v{version}/zombies/mystery_box/show_result_weapon_one with storage {ns}:zombies mystery_box.result
execute unless data storage {ns}:zombies mystery_box.result.weapon_id run data modify entity @s item set from storage {ns}:zombies mystery_box.result.display_item
execute if data storage {ns}:zombies mystery_box.result.{DUAL_WIELD} run function {ns}:v{version}/zombies/mystery_box/show_pair with storage {ns}:zombies mystery_box.result
data modify entity @s item.components."minecraft:custom_data".{ns}.mb_result set from storage {ns}:zombies mystery_box.result

# Sinks back into the box over 7.5 s (150 ticks).
function {ns}:v{version}/zombies/mystery_box/display_result

execute as @a[scores={{{ns}.zb.in_game=1}}] if score @s {ns}.mb.pid = #this_buyer {ns}.data run tellraw @s [{MGS_TAG},{{"text":"Mystery Box result ready! ","color":"light_purple"}},{{"text":"Right-click to collect!","color":"green","bold":true}}]
""")

	## Run as the buyer: re-roll against the weapons they own.
	write_versioned_function("zombies/mystery_box/pick_for_buyer", f"""
function {ns}:v{version}/zombies/mystery_box/weigh_ray_gun
function {ns}:v{version}/zombies/mystery_box/pick_random_result
scoreboard players set #mb_reroll {ns}.data 0
function {ns}:v{version}/zombies/mystery_box/reroll_owned
# No result (empty pool, or everything owned after the re-rolls) counts as owned, so the buyer is refunded.
execute unless data storage {ns}:zombies mystery_box.result.weapon_id run scoreboard players set #mb_owned {ns}.data 1

scoreboard players add #mb_dry_ray_gun {ns}.data 1
execute if data storage {ns}:zombies mystery_box.result{{weapon_id:"ray_gun"}} run scoreboard players set #mb_dry_ray_gun {ns}.data 0
""")

	## Run as the display; #this_buyer comes from show_result_one.
	write_versioned_function("zombies/mystery_box/result_all_owned", f"""
scoreboard players operation #this_paid {ns}.data = @s {ns}.mb.paid
execute as @a[scores={{{ns}.zb.in_game=1}}] if score @s {ns}.mb.pid = #this_buyer {ns}.data run scoreboard players operation @s {ns}.zb.points += #this_paid {ns}.data
execute as @a[scores={{{ns}.zb.in_game=1}}] if score @s {ns}.mb.pid = #this_buyer {ns}.data run {deny_all_owned}
""")

	write_versioned_function("zombies/mystery_box/show_result_weapon_one", f"""
$loot replace entity @s contents loot {ns}:i/$(weapon_id)
""")
	write_versioned_function("zombies/mystery_box/show_pair", f"""
$data modify entity @s item.components."minecraft:item_model" set value "{ns}:pair/$(weapon_id)"
data modify entity @s item.components."minecraft:custom_data".{ns}.stats.{DUAL_WIELD} set from storage {ns}:zombies mystery_box.result.{DUAL_WIELD}
function {ns}:v{version}/dual_wield/add_suffix {{slot:"contents"}}
""")
	for gun in PAIRS:
		Mem.ctx.assets[ns].item_models[f"pair/{gun}"] = set_json_encoder(ItemModel({"model": pair_model(gun)}), max_level=3)

	## Along the box's own up: 30 slow steps make a quarter of the way, 30 fast ones the rest.
	for name, step in (("display_rise_slow", PULL_RISE / 120), ("display_rise_fast", PULL_RISE / 40)):
		write_versioned_function(f"zombies/mystery_box/{name}", per_roll(lambda roll, step=step: f"tp @s {box_offset(roll, 0.0, step, 0.0)}"))
	write_versioned_function("zombies/mystery_box/display_result", per_roll(lambda roll: (
		f"data merge entity @s {{transformation:{box_transformation(roll, (0.0, -PULL_DROP - PULL_RISE, 0.0), scale=0.4)},start_interpolation:0,interpolation_duration:150}}"
	)))


def pair_model(gun: str) -> JsonDict:
	""" Item model of a gun and its twin, TWIN_OFFSET apart whatever the scale the gun is displayed at. """
	path: str = f"{Mem.ctx.project_id}:item/{gun}"
	scale: float = abs(Mem.ctx.assets.models[path].data["display"]["fixed"]["scale"][0])
	return {"type": "minecraft:composite", "models": [{"type": "minecraft:model", "model": path, "transformation": {
		"translation": [round(side * offset / scale, 3) for offset in TWIN_OFFSET],
		"left_rotation": [0, 0, 0, 1], "scale": [1, 1, 1], "right_rotation": [0, 0, 0, 1],
	}} for side in (-0.5, 0.5)]}

