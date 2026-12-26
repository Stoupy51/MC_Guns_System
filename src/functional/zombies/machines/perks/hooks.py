""" Losing every perk, the hover actionbar, solo Quick Revive pricing and the game hooks. """
# Imports
from stewbeet import McFunction, Mem, write_versioned_function

from ....helpers import MGS_TAG
from ...common import NEEDS_POWER, ZombiesCommon
from .definitions import PERK_DEFINITIONS, perk_effects_teardown


# Functions
def write_perk_hooks() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	perk_reset_all_players: str = "\n".join(
		f"scoreboard players reset * {ns}.zb.perk.{perk_id}"
		for perk_id in PERK_DEFINITIONS
	)

	perkpaid_reset_all_players: str = "\n".join(
		f"scoreboard players reset * {ns}.zb.perkpaid.{perk_id}"
		for perk_id in PERK_DEFINITIONS
	)

	## Run when a player goes down.
	lose_all: McFunction = ""
	for perk_id, perk_data in PERK_DEFINITIONS.items():
		removal: str = "\n".join(
			f"execute if score @s {ns}.zb.perk.{perk_id} matches 1 run {cmd.replace('{ns}', ns)}" for cmd in perk_data.removal_commands or ()
		)
		lose_all += f"""
{removal}
scoreboard players set @s {ns}.zb.perk.{perk_id} 0
"""
	write_versioned_function("zombies/perks/lose_all", f"""
{lose_all}
tellraw @s [{MGS_TAG},{{"text":"All perks lost!","color":"red"}}]

# Right away.
function {ns}:v{version}/zombies/inventory/refresh_perk_items
""")

	## Run as the player.
	name: str = f'"🥤 ",{{"storage":"{ns}:temp","nbt":"_pk_hover_name","color":"light_purple","interpret":true}}'
	write_versioned_function("zombies/perks/show_price", ZombiesCommon.price_prompt(name, "#pk_price"))
	write_versioned_function("zombies/perks/show_no_power", ZombiesCommon.closed_prompt(name, NEEDS_POWER))
	# Chip-in machines show the next chunk and the hovering player's progress.
	write_versioned_function("zombies/perks/show_chip_in", ZombiesCommon.price_prompt(name, "#pk_price", *ZombiesCommon.chip_in_notes("#pk_paid", "#pk_total")))
	write_versioned_function("zombies/perks/on_hover", f"""
execute store result storage {ns}:temp _pk_hover.id int 1 run scoreboard players get @n[tag=bs.interaction.target] {ns}.zb.perk.id
function {ns}:v{version}/zombies/perks/lookup_perk with storage {ns}:temp _pk_hover
function {ns}:v{version}/zombies/perks/get_hover_name
function {ns}:v{version}/zombies/perks/check_power
execute if score #pk_off {ns}.data matches 1 run return run function {ns}:v{version}/zombies/perks/show_no_power

function {ns}:v{version}/zombies/perks/read_price with storage {ns}:temp _pk_data
execute if score #pk_partial {ns}.data matches 1.. run return run function {ns}:v{version}/zombies/perks/show_chip_in
function {ns}:v{version}/zombies/perks/show_price
""")

	map_pool_reset: str = "\n".join(
		f"scoreboard players set #map_perk_{perk_id} {ns}.data 0"
		for perk_id in PERK_DEFINITIONS
	)
	write_versioned_function("zombies/start", f"""
# Every known score holder, offline players included.
{perk_reset_all_players}

# Chip-in progress never carries between games.
{perkpaid_reset_all_players}

# Repopulated by perks/setup.
{map_pool_reset}

# Perk effects survive a game that ended without a proper stop, and special.* can come from a class or the debug menu.
{perk_effects_teardown(ns, f"@a[scores={{{ns}.zb.in_game=1}}]")}
""")

	## Alone, it costs 500 and works without the power (see check_power). With others, it is a machine of the map like any other.
	write_versioned_function("zombies/perks/update_quick_revive", f"""
execute store result score #qr_players {ns}.data if entity @a[scores={{{ns}.zb.in_game=1}}]

execute if score #qr_players {ns}.data matches ..1 run scoreboard players set @e[tag={ns}.pk_quick_revive] {ns}.zb.perk.price 500
execute if score #qr_players {ns}.data matches ..1 as @e[type=minecraft:item_display,tag={ns}.qr_display,tag={ns}.unpowered] run function {ns}:v{version}/zombies/display/light

execute if score #qr_players {ns}.data matches 2.. as @e[tag={ns}.pk_quick_revive] run scoreboard players operation @s {ns}.zb.perk.price = @s {ns}.zb.perk.base_price
execute if score #qr_players {ns}.data matches 2.. unless score #zb_power {ns}.data matches 1 as @e[type=minecraft:item_display,tag={ns}.qr_display,tag=!{ns}.unpowered] run function {ns}:v{version}/zombies/display/dim
""")

	write_versioned_function("zombies/preload_complete", f"""
execute if data storage {ns}:zombies game.map.perks[0] run function {ns}:v{version}/zombies/perks/setup

execute if data storage {ns}:zombies game.map.perks[0] run function {ns}:v{version}/zombies/perks/update_quick_revive
""")

	## Re-checked about every second as players join and leave.
	write_versioned_function("zombies/game_tick", f"""
scoreboard players add #qr_price_tick {ns}.data 1
execute if score #qr_price_tick {ns}.data matches 20.. run scoreboard players set #qr_price_tick {ns}.data 0
execute if score #qr_price_tick {ns}.data matches 0 run function {ns}:v{version}/zombies/perks/update_quick_revive
""")

	for function in ("zombies/join_game", "zombies/reset_player"):
		write_versioned_function(function, perk_effects_teardown(ns, "@s"))
	write_versioned_function("zombies/stop", f"""
# Every known score holder, offline players included.
{perk_reset_all_players}
{perkpaid_reset_all_players}
""")

