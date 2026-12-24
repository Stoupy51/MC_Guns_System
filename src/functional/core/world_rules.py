""" The game rules a game sets are its world's: they are read before the first game starts and put back once no mode is left running. """
# Imports
from stewbeet import Mem, write_load_file, write_versioned_function

# Constants
SWITCHES: tuple[str, ...] = ("natural_health_regeneration", "immediate_respawn", "keep_inventory", "spawn_mobs", "spawn_wandering_traders")
""" Every true or false rule a mode sets. `max_entity_cramming` is the only number among them. """


# Functions
def write_world_rules() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	kept: str = f"storage {ns}:data world_rules"

	write_versioned_function("shared/world_rules/save", "\n".join(
		f"execute store result {kept}.{rule} int 1 run gamerule {rule}" for rule in (*SWITCHES, "max_entity_cramming")
	))

	switches: str = "\n".join(
		f"execute if data {kept}{{{rule}:{number}}} run gamerule {rule} {value}" for rule in SWITCHES for number, value in enumerate(("false", "true"))
	)
	write_versioned_function("shared/world_rules/restore", f"""
{switches}
function {ns}:v{version}/shared/world_rules/restore_cramming with {kept}
data remove {kept}
""")
	write_versioned_function("shared/world_rules/restore_cramming", "$gamerule max_entity_cramming $(max_entity_cramming)")

	write_load_file(f"""
# A game under way whose world was never read: players heal by themselves again after it.
execute if score #any_game_active {ns}.data matches 1 unless data {kept} run data modify {kept}.natural_health_regeneration set value 1
""")

