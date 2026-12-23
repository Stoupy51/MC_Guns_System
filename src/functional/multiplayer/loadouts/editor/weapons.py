""" The primary, secondary and Overkill gun submenus, and removing a picked gun. """
# Imports
from collections.abc import Sequence
from math import log

from stewbeet import Item, JsonDict, Mem, write_versioned_function

from .....config.catalogs import (
	COST_PRIMARY_MAG,
	COST_PRIMARY_WEAPON,
	COST_SECONDARY_MAG,
	COST_SECONDARY_WEAPON,
	PRIMARY_WEAPONS,
	SCOPE_VARIANTS,
	SECONDARY_WEAPONS,
	TRIG_OVERKILL_SEC_BASE,
	TRIG_PRIMARY_BASE,
	TRIG_REMOVE_PRIMARY,
	TRIG_REMOVE_SECONDARY,
	TRIG_SECONDARY_BASE,
	SecondaryWeapon,
	Weapon,
)
from .....config.stats.keys import CAPACITY, COOLDOWN, DAMAGE, DECAY, PELLET_COUNT, RELOAD_TIME, SINGLE_RELOAD
from ....helpers.dialogs import Dialogs
from ....helpers.pictures import picture_labels
from .shared import editor_fn, write_submenu

# Constants
BAR_LENGTH: int = 30
""" Strokes of a full stat bar. """


# Functions
def write_editor_weapons() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	fn: str = editor_fn(ns, version)

	## Weapon submenus: gun (or remove), then scope, then camo.

	primaries: list[Weapon] = [w for w in PRIMARY_WEAPONS if w.in_loadout]
	secondaries: list[SecondaryWeapon] = [w for w in SECONDARY_WEAPONS if w.in_loadout]
	primary_hint: str = f"{COST_PRIMARY_WEAPON} point, plus {COST_PRIMARY_MAG} per magazine"
	secondary_hint: str = f"{COST_SECONDARY_WEAPON} point, plus {COST_SECONDARY_MAG} per magazine"
	remove_secondary: str = remove_button("Remove Secondary", TRIG_REMOVE_SECONDARY)

	write_submenu("primary_dialog", "Primary Weapon", primary_hint, [
		*gun_buttons(ns, primaries, TRIG_PRIMARY_BASE),
		remove_button("Remove Primary", TRIG_REMOVE_PRIMARY),
	], columns=3)
	write_submenu("secondary_pistol_dialog", "Secondary Weapon", secondary_hint, [
		*gun_buttons(ns, secondaries, TRIG_SECONDARY_BASE),
		remove_secondary,
	])
	# Overkill: primaries as secondary (iron sights, camo selectable).
	write_submenu("secondary_overkill_dialog", "Overkill Secondary", secondary_hint, [
		*gun_buttons(ns, primaries, TRIG_OVERKILL_SEC_BASE),
		remove_secondary,
	], columns=3)

	# Overkill holders pick a primary, everyone else a pistol.
	write_versioned_function("multiplayer/editor/show_secondary_dialog", f"""
execute if data storage {ns}:temp editor{{perks:["overkill"]}} run return run function {fn}/show_secondary_overkill_dialog
function {fn}/show_secondary_pistol_dialog
""")

	# Gun pick: snapshot, merge the gun (scope and camo reset), commit, then scope or camo, or back to the hub on failure.
	scope_set_func: dict[tuple[str, ...], str] = {
		("", "_1", "_2", "_3", "_4"): "show_scope_primary_full",
		("", "_1", "_2", "_3"):       "show_scope_primary_no4",
		("", "_1"):                   "show_scope_primary_1only",
	}
	scope_route_lines: str = "".join(
		f'execute if data storage {ns}:temp editor{{primary:"{wp.item_id}"}} run '
		f'return run function {fn}/{scope_set_func[SCOPE_VARIANTS[wp.item_id]]}\n'
		for wp in PRIMARY_WEAPONS if wp.item_id in SCOPE_VARIANTS
	)
	pick_primary_lines: str = "".join(pick_gun_line(ns, "primary", TRIG_PRIMARY_BASE + idx, wp, mag_count=1) for idx, wp in enumerate(primaries))

	write_versioned_function("multiplayer/editor/pick_primary", f"""
# Scope and camo reset, 1 magazine.
data modify storage {ns}:temp _ed_bak set from storage {ns}:temp editor
{pick_primary_lines}
execute store success score #ed_ok {ns}.data run function {fn}/commit_check
execute if score #ed_ok {ns}.data matches 0 run return run function {fn}/hub

# Scope dialog for guns with variants, camo otherwise.
{scope_route_lines}
function {fn}/show_primary_camo_dialog
""")

	pick_secondary_lines: str = "".join(pick_gun_line(ns, "secondary", TRIG_SECONDARY_BASE + idx, wp, mag_count=0) for idx, wp in enumerate(secondaries))
	secondary_scope_route = (
		f'execute if data storage {ns}:temp editor{{secondary:"deagle"}} run '
		f'return run function {fn}/show_scope_secondary_4only\n'
	)

	write_versioned_function("multiplayer/editor/pick_secondary", f"""
# Scope and camo reset, no magazine.
data modify storage {ns}:temp _ed_bak set from storage {ns}:temp editor
{pick_secondary_lines}
execute store success score #ed_ok {ns}.data run function {fn}/commit_check
execute if score #ed_ok {ns}.data matches 0 run return run function {fn}/hub

# Scope dialog for guns with variants, camo otherwise.
{secondary_scope_route}
function {fn}/show_secondary_camo_dialog
""")

	# Overkill: a primary as the secondary (iron sights, camo selectable).
	pick_overkill_lines: str = "".join(pick_gun_line(ns, "secondary", TRIG_OVERKILL_SEC_BASE + idx, wp, mag_count=0) for idx, wp in enumerate(primaries))

	write_versioned_function("multiplayer/editor/pick_overkill_secondary", f"""
# Overkill is checked here, not only in the dialog router: a trigger can reach this function without it
# (a trigger-range overlap once did, see TRIG_KNIFE_CAMO_BASE).
execute unless data storage {ns}:temp editor{{perks:["overkill"]}} run return run function {fn}/hub

# The chosen primary becomes the secondary, with no magazine.
data modify storage {ns}:temp _ed_bak set from storage {ns}:temp editor
{pick_overkill_lines}
execute store success score #ed_ok {ns}.data run function {fn}/commit_check
execute if score #ed_ok {ns}.data matches 0 run return run function {fn}/hub

# Iron sights only, so straight to camo.
function {fn}/show_secondary_camo_dialog
""")

	# No navigation; shared by remove and the Overkill toggle.
	write_versioned_function("multiplayer/editor/clear_secondary", f"""
data modify storage {ns}:temp editor merge value {{secondary:"",secondary_name:"None",secondary_mag:"",secondary_mag_count:0,secondary_scope:"",secondary_scope_name:"Iron Sights",secondary_camo:"",secondary_camo_name:"Default",secondary_full:""}}
""")

	# The recompute refunds automatically.
	write_versioned_function("multiplayer/editor/remove_primary", f"""
data modify storage {ns}:temp editor merge value {{primary:"",primary_name:"None",primary_mag:"",primary_mag_count:1,primary_scope:"",primary_scope_name:"Iron Sights",primary_camo:"",primary_camo_name:"Default",primary_full:""}}
function {fn}/hub
""")
	write_versioned_function("multiplayer/editor/remove_secondary", f"""
function {fn}/clear_secondary
function {fn}/hub
""")


def gun_buttons(ns: str, weapons: Sequence[Weapon | SecondaryWeapon], first_trigger: int) -> list[str]:
	labels: dict[str, str] = picture_labels({weapon.item_id: weapon.display_name for weapon in weapons})
	return [Dialogs.trigger_btn(labels[weapon.item_id], gun_tooltip(ns, weapon), first_trigger + index) for index, weapon in enumerate(weapons)]


def gun_tooltip(ns: str, weapon: Weapon | SecondaryWeapon) -> str:
	""" SNBT comparing a gun to the others with a bar per stat. Its range is where half the damage is left. """
	stats: JsonDict = Item.from_id(weapon.item_id).components["custom_data"][ns]["stats"]
	pellets: int = stats.get(PELLET_COUNT, 1)
	damage: str = f"{stats[DAMAGE]} x {pellets}" if pellets > 1 else str(stats[DAMAGE])
	shots_per_second: float = 20 / stats.get(COOLDOWN, 1)
	fire_rate: str = f"{shots_per_second:.1f}/s" if COOLDOWN in stats else "as fast as you click"
	reload_seconds: float = stats[RELOAD_TIME] / 20
	half_damage_blocks: float = 0 if stats[DECAY] == 1 else 10 * log(0.5) / log(stats[DECAY])
	return ",".join((
		f'["",{{"text":"{weapon.display_name}","color":"gold","bold":true}}',
		f'"\\n",{{"text":"{weapon.category if isinstance(weapon, Weapon) else "Pistol"}","color":"gray"}},"\\n"',
		stat_bar("Damage", damage, (stats[DAMAGE] * pellets / 100) ** 0.5),
		stat_bar("Fire rate", fire_rate, (shots_per_second / 20) ** 0.5),
		stat_bar("Magazine", str(stats[CAPACITY]), (stats[CAPACITY] / 100) ** 0.5),
		stat_bar("Reload", f"{reload_seconds:.1f} s" + (" per shell" if SINGLE_RELOAD in stats else ""), 1 - reload_seconds / 8),
		stat_bar("Range", f"{half_damage_blocks:.0f} blocks", (half_damage_blocks / 140) ** 0.5) if half_damage_blocks else stat_bar("Range", "unlimited", 1),
	)) + "]"


def stat_bar(name: str, value: str, share: float) -> str:
	""" Components of one tooltip line: a bar filled to `share`, from 0 to 1, then the stat. """
	filled: int = max(1, min(BAR_LENGTH, round(share * BAR_LENGTH)))
	return (
		f'"\\n",{{"text":"{"|" * filled}","color":"green"}},{{"text":"{"|" * (BAR_LENGTH - filled)}","color":"dark_gray"}},'
		f'"  ",{{"text":"{name}","color":"gray"}},{{"text":"  {value}"}}'
	)


def remove_button(label: str, trigger: int) -> str:
	return Dialogs.trigger_btn(f'["","🗑 ",{{"text":"{label}","color":"red"}}]', '{"text":"Gives its points back"}', trigger)


def pick_gun_line(ns: str, field: str, trigger: int, weapon: Weapon | SecondaryWeapon, mag_count: int) -> str:
	""" Line merging a picked gun into the editor's `field` slot when the trigger matches, resetting its scope and camo.

	Args:
		field: `primary` or `secondary`, the prefix of every editor field written.
	"""
	return (
		f'execute if score @s {ns}.player.config matches {trigger} run '
		f'data modify storage {ns}:temp editor merge value '
		f'{{{field}:"{weapon.item_id}",{field}_name:"{weapon.display_name}",{field}_mag:"{weapon.magazine_id}",{field}_mag_count:{mag_count},'
		f'{field}_scope:"",{field}_scope_name:"Iron Sights",{field}_camo:"",{field}_camo_name:"Default",{field}_full:"{weapon.item_id}"}}\n'
	)

