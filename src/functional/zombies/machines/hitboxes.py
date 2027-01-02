""" The two hitboxes of a wide machine, side by side.

The game gives an interaction one width for both horizontal axes, and a player whose eyes are inside one sends it every right click instead of firing.
So a wide machine is clicked through two that barely leave its block, and the machine itself is an interaction without size between them.
"""
# Imports
from stewbeet import Mem, write_versioned_function

# Constants
HITBOX_OFFSETS: tuple[float, float] = (0.5, -0.5)
""" Where they stand from the middle of the machine, to its left. Each is a block wide. """
HITBOX_FORWARD: float = 0.05
""" How far they come out of the block: flush with it, the game gives the click to the block. """


# Functions
def write_hitboxes() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	target: str = "@n[type=minecraft:interaction,tag=bs.interaction.target]"

	## Run as the player: $(run) finds the machine as the target of Bookshelf, as if it had been clicked itself.
	write_versioned_function("zombies/hitbox/relay", f"""
execute as {target} at @s run function {ns}:v{version}/zombies/hitbox/to_machine
$function $(run)
tag {target} remove bs.interaction.target
""")
	write_versioned_function("zombies/hitbox/to_machine", f"""
tag @s remove bs.interaction.target
tag @n[type=minecraft:interaction,tag={ns}.has_hitboxes,distance=..1] add bs.interaction.target
""")


def summon_hitbox(place: str) -> str:
	""" Command summoning a hitbox that goes 2 blocks down from a place. """
	ns: str = Mem.ctx.project_id
	return f'summon minecraft:interaction {place} {{width:1.0f,height:-2.0f,response:true,Tags:["{ns}.hitbox","{ns}.hitbox_new","{ns}.zombies_entity"]}}'


def listen_hitboxes(events: dict[str, str]) -> str:
	""" Commands connecting the hitboxes just summoned to the functions of their machine.

	Args:
		events: The versioned function to run, by event of Bookshelf such as "on_hover".
	"""
	ns: str = Mem.ctx.project_id
	new: str = f"@e[type=minecraft:interaction,tag={ns}.hitbox_new]"
	functions: str = f"{ns}:v{Mem.ctx.project_version}"
	lines: str = "\n".join(
		f"""execute as {new} run function #bs.interaction:{event} {{run:'function {functions}/zombies/hitbox/relay {{run:"{functions}/{path}"}}',executor:"source"}}"""
		for event, path in events.items()
	)
	return f"""
{lines}
tag {new} remove {ns}.hitbox_new
""".strip()

