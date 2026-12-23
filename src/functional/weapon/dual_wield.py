""" Dual wield: a gun whose stats hold `dual_wield` is fired along with a second one in the off hand, its twin.

The right click fires the gun and the left click its twin. When the gun fires as long as the button is held, both do, in turn.
The twin may be any gun. It takes its bullets from the magazine of the first one, whose reload and fire rate it shares.
"""
# Imports
from stewbeet import Mem, write_function, write_load_file, write_versioned_function

from ...config.stats.keys import DUAL_WIELD, FIRE_MODE, MODELS
from ..helpers.probes import Probe


# Functions
def main() -> None:
	write_triggers()
	write_shot()
	write_twin()
	write_pairing()


def write_triggers() -> None:
	""" Write the clicks. The twin is a fungus on a stick to read the right one, as holding a consumable makes the client ignore left clicks. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_load_file(f"""
scoreboard objectives add {ns}.left_click dummy
scoreboard objectives add {ns}.left_cooldown dummy
scoreboard objectives add {ns}.left_next dummy
""")

	# Run from player/tick, before player/right_click.
	write_versioned_function("dual_wield/right_click", f"""
scoreboard players set @s {ns}.held_click 0
scoreboard players set @s {ns}.pending_clicks 1
execute if data storage {ns}:gun all.stats{{{FIRE_MODE}:"semi"}} run return run scoreboard players set @s {ns}.left_next 0
execute if data storage {ns}:gun all.stats{{{FIRE_MODE}:"pump"}} run return run scoreboard players set @s {ns}.left_next 0

# The client repeats a held click every 4 ticks: these keep firing until the next one.
scoreboard players set @s {ns}.pending_clicks 5
""")

	write_versioned_function("player/tick", f"""
execute if score @s {ns}.left_click matches 1.. run function {ns}:v{version}/dual_wield/left_click
""")
	write_versioned_function("dual_wield/left_click", f"""
scoreboard players set @s {ns}.left_click 0
execute unless data storage {ns}:gun all.stats.{DUAL_WIELD} run return fail
execute if entity @s[tag={ns}.reloading] run return fail
execute if score @s {ns}.left_cooldown > #total_tick {ns}.data run return fail

# A right click on a cooldown of its own. The one of a reload, started by an empty magazine, stands for both guns.
scoreboard players operation #right_cooldown {ns}.data = @s {ns}.cooldown
scoreboard players operation @s {ns}.cooldown = #total_tick {ns}.data
scoreboard players set @s {ns}.held_click 0
scoreboard players set @s {ns}.pending_clicks 1
scoreboard players set @s {ns}.left_next 1
scoreboard players set @s {ns}.ab_force 1
function {ns}:v{version}/player/right_click
execute if entity @s[tag={ns}.reloading] run return 0
scoreboard players operation @s {ns}.left_cooldown = @s {ns}.cooldown
scoreboard players operation @s {ns}.cooldown = #right_cooldown {ns}.data
""")

	write_versioned_function("switch/on_weapon_switch", f"""
scoreboard players operation @s {ns}.left_cooldown = @s {ns}.cooldown
""")


def write_shot() -> None:
	""" Write what a shot changes with the gun it leaves: #shot_hand is 1 for the right one, 2 for the twin, 0 out of a dual wield. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_versioned_function("player/fire_weapon", f"""
execute if data storage {ns}:gun all.stats.{DUAL_WIELD} run function {ns}:v{version}/dual_wield/shoot
""", prepend=True)
	write_versioned_function("dual_wield/shoot", f"""
scoreboard players set #shot_hand {ns}.data 1
execute if score @s {ns}.left_next matches 1 run scoreboard players set #shot_hand {ns}.data 2
execute store success score @s {ns}.left_next if score #shot_hand {ns}.data matches 1
execute if score #shot_hand {ns}.data matches 1 run return run {kick("mainhand", 2)}
{kick("offhand", 2)}

# The twin shoots with its own stats and sounds when it has some.
data modify storage {ns}:gun twin set from storage {ns}:gun all.stats.{DUAL_WIELD}
execute if data storage {ns}:gun twin.stats run data modify storage {ns}:gun all.stats set from storage {ns}:gun twin.stats
execute if data storage {ns}:gun twin.sounds run data modify storage {ns}:gun all.sounds set from storage {ns}:gun twin.sounds
""")

	# Before the bullet leaves the magazine, which is the one of the main gun.
	write_versioned_function("player/right_click", f"""
execute if score #shot_hand {ns}.data matches 1.. run function {ns}:v{version}/dual_wield/after_shot
""")
	write_versioned_function("dual_wield/after_shot", f"""
execute if score #shot_hand {ns}.data matches 2 run function {ns}:v{version}/utils/copy_gun_data
scoreboard players set #shot_hand {ns}.data 0
""")

	write_versioned_function("player/offhand_swap_check", "\n".join(
		f"execute if items entity @s weapon.{hand} *[repair_cost={ticks}] run {kick(hand, ticks - 1)}"
		for hand in ("mainhand", "offhand") for ticks in (1, 2)
	))


def write_twin() -> None:
	""" Write the gun of the off hand, there as long as the other one is held and gone with it for a reload. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	twin: str = f"*[custom_data~{{{ns}:{{twin:true}}}}]"

	write_versioned_function("player/tick", f"""
execute if data storage {ns}:gun all.stats.{DUAL_WIELD} unless entity @s[tag={ns}.reloading] unless items entity @s weapon.offhand * run function {ns}:v{version}/dual_wield/draw
execute if items entity @s weapon.offhand {twin} run function {ns}:v{version}/dual_wield/check
""")
	write_versioned_function("dual_wield/check", f"""
execute if data storage {ns}:gun all.stats.{DUAL_WIELD} unless entity @s[tag={ns}.reloading] run return 0
item replace entity @s weapon.offhand with minecraft:air
""")

	write_versioned_function("dual_wield/draw", f"""
# One moved elsewhere from the inventory screen goes away first.
clear @s {twin}

# The main gun lets the right click through to the twin, and stays still on a left click.
item modify entity @s weapon.mainhand {{type:"minecraft:set_components",components:{{"!minecraft:consumable":{{}},"!minecraft:food":{{}},"minecraft:attack_animation":{{type:"none"}}}}}}

data modify storage {ns}:temp twin.name set from storage {ns}:gun all.stats.{DUAL_WIELD}.name
data modify storage {ns}:temp twin.model set from storage {ns}:gun all.stats.{MODELS}.normal
data modify storage {ns}:temp twin.model set from storage {ns}:gun all.stats.{DUAL_WIELD}.model
function {ns}:v{version}/dual_wield/give_twin with storage {ns}:temp twin
""")
	write_versioned_function("dual_wield/give_twin", f"""
$item replace entity @s weapon.offhand with minecraft:warped_fungus_on_a_stick[item_model="$(model)",item_name=$(name),max_stack_size=1,custom_data={{{ns}:{{twin:true}}}}]
""")


def write_pairing() -> None:
	""" Write the function making a dual wield of any two guns, for a map to add its own. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	gun: str = f"*[custom_data~{{{ns}:{{gun:true}}}}]"
	pair: str = f"data modify storage {ns}:gun all.stats.{DUAL_WIELD}"
	other: str = f'set from entity {Probe.ITEM_DISPLAY} item.components."minecraft:custom_data".{ns}'

	write_function(f"{ns}:dual_wield/pair", f"""
# Run as a player holding a gun in each hand: the one of the off hand becomes the twin of the other.
execute unless items entity @s weapon.mainhand {gun} run return fail
execute unless items entity @s weapon.offhand {gun} run return fail

function {ns}:v{version}/utils/copy_gun_data
{Probe.item("weapon.offhand")}
{pair} set value {{}}
{pair}.name set from entity {Probe.ITEM_DISPLAY} item.components."minecraft:item_name"
{pair}.model {other}.stats.{MODELS}.normal
{pair}.stats {other}.stats
{pair}.sounds {other}.sounds
item modify entity @s weapon.mainhand {ns}:v{version}/update_stats
item replace entity @s weapon.offhand with minecraft:air
""")


def kick(hand: str, ticks: int) -> str:
	""" Command marking the gun of @s in a hand as recoiling for some ticks: the game lowers a held item that changes, and raises it once it is back. """
	return f'item modify entity @s weapon.{hand} {{type:"minecraft:set_components",components:{{"minecraft:repair_cost":{ticks}}}}}'

