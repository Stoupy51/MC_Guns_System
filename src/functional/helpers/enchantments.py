""" Enchantments players never see, for what the game makes of the item an entity holds. """
# Imports
from stewbeet import Enchantment, JsonDict, Mem, set_json_encoder


# Functions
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

