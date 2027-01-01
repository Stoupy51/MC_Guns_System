""" Enchantments players never see, for what the game makes of the item an entity holds. """
# Imports
from stewbeet import Enchantment, JsonDict, Mem, set_json_encoder, write_function


# Functions
def run_versioned_function(name: str, path: str) -> JsonDict:
	""" An effect of the enchantment `name` running the versioned function at `path`.

	The game keeps the enchantment it read when the server started, so it goes through a function without a version:
		a new version of the pack then only needs a /reload.
	"""
	ns: str = Mem.ctx.project_id
	write_function(f"{ns}:enchantment/{name}", f"function {ns}:v{Mem.ctx.project_version}/{path}")
	return {"effect": {"type": "minecraft:run_function", "function": f"{ns}:enchantment/{name}"}}


def write_enchantment(name: str, effects: JsonDict) -> None:
	""" An enchantment that acts from the main hand. Not versioned, as its id lives in item stacks.

	The game only learns it when the server starts: after a mere /reload, a function that names it fails to load, so give the item in a function of its own.
	"""
	Mem.ctx.data[Mem.ctx.project_id].enchantments[name] = set_json_encoder(Enchantment({
		"description": "",
		"supported_items": [],
		"weight": 1,
		"max_level": 1,
		"min_cost": {"base": 0, "per_level_above_first": 0},
		"max_cost": {"base": 0, "per_level_above_first": 0},
		"anvil_cost": 0,
		"slots": ["mainhand"],
		"effects": effects,
	}), max_level=-1)

