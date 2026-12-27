""" Every item definition except camos (camo.py).

Registration order sets Mem.definitions order.
"""
# Imports
from stewbeet import Item, JsonDict, Mem

from ..config.catalogs import SCOPE_VARIANTS
from ..config.stats.casings import (
	CASING_9X18MM,
	CASING_9X19MM,
	CASING_12GA3IN,
	CASING_12GA275IN,
	CASING_32ACP,
	CASING_45ACP,
	CASING_46X30MM,
	CASING_50AE,
	CASING_50BMG,
	CASING_338LAPUA,
	CASING_556X45MM,
	CASING_762X25MM,
	CASING_762X39MM,
	CASING_762X51MM,
	CASING_762X54MM,
)
from ..config.stats.items import ItemBuilder
from ..config.stats.keys import CAPACITY, REMAINING_BULLETS
from ..config.stats.weapons.grenades import (
	FLASH_GRENADE,
	FRAG_GRENADE,
	MONKEY_BOMB,
	SEMTEX,
	SMOKE_GRENADE,
	WEB_GRENADE,
)
from ..config.stats.weapons.melee import MELEE_WEAPONS
from ..config.stats.weapons.pistols import (
	DEAGLE,
	GLOCK17,
	GLOCK18,
	M9,
	M1911,
	MAKAROV,
	RAY_GUN,
	VZ61,
)
from ..config.stats.weapons.rifles import (
	AK47,
	AUG,
	FAMAS,
	FNFAL,
	G3A3,
	M4A1,
	M16A4,
	SCAR17,
)
from ..config.stats.weapons.shotguns import M500, M590, SPAS12
from ..config.stats.weapons.smgs import MAC10, MP5, MP7, PPSH41, STEN
from ..config.stats.weapons.snipers import M24, M82, MOSIN, SVD
from ..config.stats.weapons.special import M249, RPG7, RPK

# Constants
WEAPON_STATS: dict[str, JsonDict] = {
	"ak47": AK47, "aug": AUG, "famas": FAMAS, "fnfal": FNFAL, "g3a3": G3A3,
	"m4a1": M4A1, "m16a4": M16A4, "m24": M24, "m82": M82, "m249": M249,
	"m500": M500, "m590": M590, "mac10": MAC10, "mosin": MOSIN, "mp5": MP5,
	"mp7": MP7, "ppsh41": PPSH41, "rpk": RPK, "scar17": SCAR17, "spas12": SPAS12,
	"sten": STEN, "svd": SVD,
	# Pistols
	"m1911": M1911, "m9": M9, "deagle": DEAGLE, "makarov": MAKAROV,
	"glock17": GLOCK17, "glock18": GLOCK18, "vz61": VZ61, "ray_gun": RAY_GUN,
}

# Rarity overrides.
WEAPON_RARITY: dict[str, str] = {
	"ray_gun": "epic",
}

# Weapons with a reusable magazine, each with a full and an "_empty" variant; the capacity comes from the weapon's CAPACITY stat.
MAGAZINES: tuple[str, ...] = (
	"ak47", "aug", "deagle", "famas", "fnfal", "g3a3", "glock17", "glock18",
	"m16a4", "m1911", "m249", "m4a1", "m82", "m9", "mac10", "makarov",
	"mp5", "mp7", "ppsh41", "rpk", "scar17", "sten", "svd", "vz61",
)

# Individual rounds that stack, one bullet each; reloading consumes items from the stack, not the whole stack.
CONSUMABLE_MAGAZINES: dict[str, str] = {
	"rpg7_rocket": "rpg7",
	"mosin_bullet": "mosin",
	"m24_bullet": "m24",
	"spas12_shell": "spas12",
	"m500_shell": "m500",
	"m590_shell": "m590",
	"element_115": "ray_gun",
}
""" Round item id: weapon id. """

CASINGS: tuple[str, ...] = (
	CASING_9X18MM, CASING_9X19MM, CASING_12GA3IN, CASING_12GA275IN, CASING_32ACP,
	CASING_45ACP, CASING_46X30MM, CASING_50AE, CASING_50BMG, CASING_338LAPUA,
	CASING_556X45MM, CASING_762X25MM, CASING_762X39MM, CASING_762X51MM,
	CASING_762X54MM,
)

PERK_MACHINES: tuple[str, ...] = (
	"juggernog", "speed_cola", "double_tap", "quick_revive", "mule_kick", "stamin_up", "phd_flopper",
	"deadshot", "timeslip", "electric_cherry", "widows_wine", "dying_wish", "tombstone", "whos_who",
)
""" Perks with a machine of their own. """

# Functions
def unlit_model(model_name: str, texture_ending: str = "") -> JsonDict:
	""" A machine with its lights out, in the version of its textures with that ending. """
	model: JsonDict = ItemBuilder.load_model(ItemBuilder.get_model_path(model_name))
	model["textures"] = {slot: texture + texture_ending for slot, texture in model["textures"].items()}
	for element in model["elements"]:
		element.pop("light_emission", None)
	return model

def power_switch_on_model() -> JsonDict:
	""" The breaker once thrown: its lever down and its lamp lit. """
	model: JsonDict = ItemBuilder.load_model(ItemBuilder.get_model_path("power_switch"))
	model["textures"] = {slot: f"{texture}_on" for slot, texture in model["textures"].items()}
	for element in model["elements"]:
		if element["name"].startswith("lever"):
			element["rotation"]["x"] -= 110
		elif element["name"] == "lamp":
			element["light_emission"] = 15
	return model

def turret_head_fire_model() -> JsonDict:
	""" The gun of the turret as it fires, a flash at the end of its barrel. """
	model: JsonDict = ItemBuilder.load_model(ItemBuilder.get_model_path("turret_head"))
	flash: JsonDict = ItemBuilder.load_model(ItemBuilder.get_model_path("turret_flash"))
	model["textures"]["flash"] = flash["textures"]["flash"]
	model["elements"] += flash["elements"]
	return model

def add_casings() -> None:
	""" Ejected bullet casings, named after their cartridge. """
	for casing in CASINGS:
		ItemBuilder.add_item(casing, model_path="auto").components["item_name"] = {"text": casing, "color": "white"}

def add_magazines() -> None:
	""" Reusable magazines (full + empty) and the stacking single-round items. """
	ns: str = Mem.ctx.project_id
	for weapon in MAGAZINES:
		capacity: int = int(WEAPON_STATS[weapon]["stats"][CAPACITY])
		for is_empty in (False, True):
			item: str = f"{weapon}_mag{'_empty' if is_empty else ''}"
			Item(
				id=item,
				override_model=ItemBuilder.load_model(ItemBuilder.get_model_path(item)),
				components={
					"max_stack_size": 1,
					"custom_data": {ns: {"magazine": True, "weapon": weapon, "stats": {REMAINING_BULLETS: 0 if is_empty else capacity, CAPACITY: capacity}}},
					"rarity": "common",
				}
			)

	for item_name, weapon in CONSUMABLE_MAGAZINES.items():
		Item(
			id=item_name,
			override_model=ItemBuilder.load_model(ItemBuilder.get_model_path(item_name)),
			components={
				"max_stack_size": 64,
				"custom_data": {ns: {"magazine": True, "consumable": True, "weapon": weapon, "stats": {REMAINING_BULLETS: 1, CAPACITY: 1}}},
				"rarity": "common",
			}
		)

def add_melee_weapons() -> None:
	""" The starting knife and its Black Ops 2 upgrades; `knife` marks them all as `kind 1` wallbuys. """
	ns: str = Mem.ctx.project_id

	for melee in MELEE_WEAPONS:
		components: JsonDict = {
			"max_stack_size": 1,
			"rarity": melee.rarity,
			"unbreakable": {},
			"custom_data": {ns: {"knife": True, melee.item_id: True}},
			"item_name": [{"text": melee.display_name, "color": melee.name_color, "italic": False}],
			**({"lore": [[{"text": f"One-hit kills until ~round {melee.one_hit_until}", "color": "gray", "italic": False}]]} if melee.one_hit_until else {}),
			"attribute_modifiers": [
				{"type": "attack_damage", "amount": melee.damage, "operation": "add_value", "slot": "mainhand", "id": "minecraft:base_attack_damage"},
				{"type": "attack_speed", "amount": melee.attack_speed, "operation": "add_value", "slot": "mainhand", "id": "minecraft:base_attack_speed"},
				{"type": "entity_interaction_range", "amount": melee.reach_modifier, "operation": "add_value", "slot": "mainhand", "id": f"{ns}:knife_range"},
			],
		}
		Item(
			id=melee.item_id,
			base_item="minecraft:iron_sword",
			components=components,
			override_model=ItemBuilder.load_model(ItemBuilder.get_model_path(melee.item_id)),
		)

def add_machines_and_props() -> None:
	""" Zombies map props: Pack-a-Punch, Mystery Box, perk machines, breaker, turret. """
	Item(id="pack_a_punch", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("pack_a_punch")))

	# Base and lid, so the lid can open.
	Item(id="mystery_box_base", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("mystery_box_base")))
	Item(id="mystery_box_lid", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("mystery_box_lid")))
	# The column of light over the box in use.
	Item(id="mystery_box_beam", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("mystery_box_beam")))
	# The lightning it vanishes and lands in when it moves.
	Item(id="mystery_box_lightning", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("mystery_box_lightning")))
	# The crate without its lid at the inactive roam spots.
	Item(id="mystery_box_disabled", override_model=unlit_model("mystery_box_base", "_disabled"))
	# What comes out in place of a gun or a perk when the Mystery Box or Der Wunderfizz moves.
	Item(id="teddy_bear", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("teddy_bear")))

	# Der Wunderfizz sells any perk, so it is the machine of none; open in the middle, where the perk floats.
	wunderfizz: str = f"{Mem.ctx.project_id}:item/der_wunderfizz"
	Item(id="perk_machine", override_model={"parent": wunderfizz, "textures": {"0": wunderfizz}})
	for item_id in (*(f"perk_machine_{perk}" for perk in PERK_MACHINES), "der_wunderfizz", "der_wunderfizz_disabled"):
		Item(id=item_id, override_model=ItemBuilder.load_model(ItemBuilder.get_model_path(item_id)))
	# Without the power, a display darkens them too (zombies/display/dim).
	for item_id in (*(f"perk_machine_{perk}" for perk in PERK_MACHINES), "pack_a_punch"):
		Item(id=f"{item_id}_disabled", override_model=unlit_model(item_id))

	Item(id="power_switch", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("power_switch")))
	Item(id="power_switch_on", override_model=power_switch_on_model())

	# Fixed base, yoke that turns, and head that aims (centred on [8,8,8], barrel along +Z for a facing-entity display).
	Item(id="turret_base", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("turret_base")))
	Item(id="turret_yoke", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("turret_yoke")))
	Item(id="turret_head", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("turret_head")))
	Item(id="turret_head_fire", override_model=turret_head_fire_model())

def add_weapons() -> None:
	""" The RPG-7, then every gun with its scope variants; each gets a `_zoom` twin. """
	for name in ("rpg7", "rpg7_zoom", "rpg7_empty", "rpg7_empty_zoom"):
		ItemBuilder.add_item(name, stats=RPG7, model_path="auto")

	for weapon_id, stats in WEAPON_STATS.items():
		rarity: str | None = WEAPON_RARITY.get(weapon_id)
		for suffix in SCOPE_VARIANTS.get(weapon_id, ("",)):
			for name in (f"{weapon_id}{suffix}", f"{weapon_id}{suffix}_zoom"):
				item: Item = ItemBuilder.add_item(name, stats=stats, model_path="auto")
				if rarity:
					item.components["rarity"] = rarity

def add_grenades() -> None:
	""" Throwables, including the two that are never in a multiplayer loadout. """
	for grenade_id, stats in (
		("frag_grenade", FRAG_GRENADE), ("semtex", SEMTEX),
		("smoke_grenade", SMOKE_GRENADE), ("flash_grenade", FLASH_GRENADE), ("web_grenade", WEB_GRENADE),
	):
		ItemBuilder.add_item(grenade_id, stats=stats, model_path="auto", max_stack_size=4)

	# Zombies-only tactical (mystery box, wallbuys), capped at 3 by the give and refill functions. Once thrown, it claps its cymbals.
	ItemBuilder.add_item("monkey_bomb", stats=MONKEY_BOMB, model_path="auto", max_stack_size=3)
	Item(id="monkey_bomb_clap", override_model=ItemBuilder.load_model(ItemBuilder.get_model_path("monkey_bomb_clap")))

def main() -> None:
	""" Register every item, in the order that defines Mem.definitions ordering. """
	add_casings()
	add_magazines()
	add_melee_weapons()
	add_machines_and_props()
	add_weapons()
	add_grenades()

