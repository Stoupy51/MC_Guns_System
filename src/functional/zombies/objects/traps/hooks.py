""" Hover feedback and the game tick / preload hooks. """
# Imports
from stewbeet import Mem, write_versioned_function

from ...common import NEEDS_POWER, ZombiesCommon

# Constants
TRAP_NAMES: dict[int, tuple[str, str, str]] = {0: ("🔥", "Fire Trap", "red"), 1: ("⚡", "Electric Trap", "aqua"), 2: ("🔫", "Turret Trap", "gold")}
""" Icon, name and color of a trap by its `zb.trap.type`. """


# Functions
def write_trap_hooks() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	names: str = "\n".join(
		f'execute if score #trap_type {ns}.data matches {trap} run data modify storage {ns}:temp _trap_name set value ["{icon} ",{{"text":"{name}","color":"{color}"}}]'
		for trap, (icon, name, color) in TRAP_NAMES.items()
	)

	name: str = f'{{"storage":"{ns}:temp","nbt":"_trap_name","interpret":true}}'
	centre: str = f"@e[type=minecraft:marker,tag={ns}.trap_center]"

	## Run as the player.
	write_versioned_function("zombies/traps/on_hover", f"""
scoreboard players operation #trap_id {ns}.data = @n[tag=bs.interaction.target] {ns}.zb.trap.id
scoreboard players operation #trap_price {ns}.data = @n[tag=bs.interaction.target] {ns}.zb.trap.price
scoreboard players operation #trap_type {ns}.data = @n[tag=bs.interaction.target] {ns}.zb.trap.type

data modify storage {ns}:temp _trap_name set value ["⚠ ",{{"text":"Trap","color":"red"}}]
{names}
execute if score @n[tag=bs.interaction.target] {ns}.zb.trap.power matches 1 unless score #zb_power {ns}.data matches 1 run return run function {ns}:v{version}/zombies/traps/show_no_power

# Seconds left, rounded up.
execute as {centre} if score @s {ns}.zb.trap.id = #trap_id {ns}.data run scoreboard players operation #trap_left {ns}.data = @s {ns}.zb.trap.timer
execute as {centre} if score @s {ns}.zb.trap.id = #trap_id {ns}.data run scoreboard players operation #trap_wait {ns}.data = @s {ns}.zb.trap.cd
scoreboard players add #trap_wait {ns}.data 19
scoreboard players operation #trap_wait {ns}.data /= #20 {ns}.data
execute if score #trap_left {ns}.data matches 1.. run return run function {ns}:v{version}/zombies/traps/show_active
execute if score #trap_wait {ns}.data matches 1.. run return run function {ns}:v{version}/zombies/traps/show_cooldown

{ZombiesCommon.price_prompt(name, "#trap_price")}
""")
	write_versioned_function("zombies/traps/show_no_power", ZombiesCommon.closed_prompt(name, NEEDS_POWER))
	write_versioned_function("zombies/traps/show_active", ZombiesCommon.closed_prompt(name, '{"text":"Active","color":"green"}'))
	write_versioned_function("zombies/traps/show_cooldown", ZombiesCommon.closed_prompt(
		name, '{"text":"Ready in ","color":"gray"}', f'{{"score":{{"name":"#trap_wait","objective":"{ns}.data"}},"color":"yellow"}}', '{"text":"s","color":"gray"}',
	))

	write_versioned_function("zombies/game_tick", f"""
execute as @e[type=minecraft:marker,tag={ns}.trap_center,scores={{{ns}.zb.trap.timer=1..}}] at @s run function {ns}:v{version}/zombies/traps/active_tick

# Real time through #tick_delta, like the active timer.
execute as @e[type=minecraft:marker,tag={ns}.trap_center,scores={{{ns}.zb.trap.cd=1..}}] run function {ns}:v{version}/zombies/traps/cooldown_tick
""")

	write_versioned_function("zombies/preload_complete", f"""
execute if data storage {ns}:zombies game.map.traps[0] run function {ns}:v{version}/zombies/traps/setup
""")

