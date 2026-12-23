""" The camo submenus that finish a weapon or grenade pick and return to the hub. """
# Imports
from dataclasses import dataclass

from stewbeet import Mem, write_versioned_function

from .....config.catalogs import (
	CAMO_VARIANTS,
	TRIG_EQUIP1_CAMO_BASE,
	TRIG_EQUIP2_CAMO_BASE,
	TRIG_KNIFE_CAMO_BASE,
	TRIG_PRIMARY_CAMO_BASE,
	TRIG_SECONDARY_CAMO_BASE,
)
from ....helpers.dialogs import Dialogs
from ....helpers.pictures import picture_labels
from .shared import editor_fn, write_submenu


# Classes
@dataclass(frozen=True)
class CamoMenu:
	""" The camo choice of one item of the loadout. """
	name: str
	title: str
	field: str
	""" Prefix of the editor fields it writes. """
	item: str
	""" Macro giving the id of the item without its camo. """
	trigger: int


# Constants
CAMO_MENUS: list[CamoMenu] = [
	CamoMenu(name="primary", title="Primary Camo", field="primary", item="$(primary)$(primary_scope)", trigger=TRIG_PRIMARY_CAMO_BASE),
	CamoMenu(name="secondary", title="Secondary Camo", field="secondary", item="$(secondary)$(secondary_scope)", trigger=TRIG_SECONDARY_CAMO_BASE),
	CamoMenu(name="equip1", title="Grenade 1 Camo", field="equip_slot1", item="$(equip_slot1)", trigger=TRIG_EQUIP1_CAMO_BASE),
	CamoMenu(name="equip2", title="Grenade 2 Camo", field="equip_slot2", item="$(equip_slot2)", trigger=TRIG_EQUIP2_CAMO_BASE),
	CamoMenu(name="knife", title="Knife Camo", field="knife", item="combat_knife", trigger=TRIG_KNIFE_CAMO_BASE),
]


# Functions
def write_editor_camos() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	fn: str = editor_fn(ns, version)

	for menu in CAMO_MENUS:
		labels: dict[str, str] = picture_labels({f"{menu.item}{camo.suffix}": camo.display_name for camo in CAMO_VARIANTS})
		write_submenu(f"{menu.name}_camo_dialog", menu.title, "Free, cosmetic only", [
			Dialogs.trigger_btn(label, '{"text":"Free"}', menu.trigger + index) for index, label in enumerate(labels.values())
		], columns=1)

		picks: str = "\n".join(
			f'execute if score @s {ns}.player.config matches {menu.trigger + index} run '
			f'data modify storage {ns}:temp editor merge value {{{menu.field}_camo:"{camo.suffix}",{menu.field}_camo_name:"{camo.display_name}"}}'
			for index, camo in enumerate(CAMO_VARIANTS)
		)
		# Only a gun has a *_full field, its id with scope and camo.
		full: str = f"function {fn}/set_{menu.name}_full with storage {ns}:temp editor" if menu.name in ("primary", "secondary") else ""
		write_versioned_function(f"multiplayer/editor/pick_{menu.name}_camo", f"""
{picks}
{full}
function {fn}/hub
""")

	write_versioned_function("multiplayer/editor/set_primary_full", f"""$data modify storage {ns}:temp editor.primary_full set value "$(primary)$(primary_scope)$(primary_camo)"
""")
	write_versioned_function("multiplayer/editor/set_secondary_full", f"""$data modify storage {ns}:temp editor.secondary_full set value "$(secondary)$(secondary_scope)$(secondary_camo)"
""")

