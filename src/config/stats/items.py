""" Item registration: the add_item() builder and the model loading it depends on. """
# Imports
import json

import stouputils as stp
from stewbeet import CUSTOM_ITEM_VANILLA, Item, JsonDict, Mem


# Classes
class ItemBuilder:
	""" Items helpers. """

	# Constants
	SRC_ROOT: str = stp.get_root_path(__file__, go_up=2)
	""" The src/ directory. Two levels up from config/stats/items.py. """
	ITEM_MODELS_PATH: str = f"{SRC_ROOT}/database/models"
	ALL_SLOTS: tuple[str, ...] = (
		*[f"hotbar.{i}" for i in range(9)],
		"weapon.offhand",
		*[f"inventory.{i}" for i in range(3*9)],
		"player.cursor",
		*[f"player.crafting.{i}" for i in range(4)],
	)
	ALL_SLOT_RANGES: tuple[str, ...] = ("container.*", "weapon.offhand", "player.cursor", "player.crafting.*")
	""" The slots of `ALL_SLOTS` as ranges, for `if items` tests that only ask whether any slot matches. """

	# Functions
	@staticmethod
	def get_model_path(model_name: str) -> str: return f"{ItemBuilder.ITEM_MODELS_PATH}/{model_name}.json"
	@staticmethod
	def load_model(path: str) -> JsonDict:
		return json.loads(stp.read_file(path).replace("mgs:item", f"{Mem.ctx.project_id}:item"))

	@staticmethod
	def mirror_to_left_hand(model: JsonDict) -> None:
		""" Make an item look the same in the left hand as in the right one, for a dual wield.
		The game reverses the rotations it is given for the left hand, so these are written reversed: the barrel still points forward. """
		display: JsonDict = model["display"]
		for person in ("firstperson", "thirdperson"):
			right: JsonDict = display[f"{person}_righthand"]
			x, y, z = right.get("rotation", (0, 0, 0))
			display[f"{person}_lefthand"] = {**right, "rotation": [x, -y, -z]}

	@staticmethod
	def add_item(id: str, stats: JsonDict | None = None, model_path: str | None = None, max_stack_size: int = 1) -> Item:
		if model_path == "auto":
			model_path = ItemBuilder.get_model_path(id)
		ns: str = Mem.ctx.project_id
		components: JsonDict = {
			"max_stack_size": max_stack_size,
			"custom_data": {ns: {"gun":True, **stats} if stats else {"casing":True}},
			"rarity": "common",
		}
		model: JsonDict | None = ItemBuilder.load_model(model_path) if model_path else None
		if stats:
			if model:
				ItemBuilder.mirror_to_left_hand(model)

			# Left-click detection (weapon/left_click): piercing_weapon makes every swing fire the enchantment's post_piercing_attack, even at air,
			# which reloads. The zero attack_range keeps that swing from hitting anyone. The enchantment is hidden from the tooltip and its glint suppressed.
			components |= {
				"piercing_weapon": {},
				"attack_range": {"max_reach": 0.0, "max_creative_reach": 0.0, "hitbox_margin": 0.0},
				"enchantments": {f"{ns}:left_click": 1},
				"enchantment_glint_override": False,
				# The game folds a tooltip at 170 pixels by default, less than a stat line after a few Pack-a-Punch levels.
				"tooltip_display": {"split_lines": False, "hidden_components": ["minecraft:enchantments"]},
			}
		return Item(
			id=id,
			base_item="minecraft:poisonous_potato" if stats else CUSTOM_ITEM_VANILLA,
			components=components,
			override_model=model,
		)

