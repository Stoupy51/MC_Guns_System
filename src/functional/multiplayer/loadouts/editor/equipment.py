""" The two grenade submenus, where None clears the slot. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import (
	COST_GRENADE,
	GRENADE_TYPES,
	TRIG_EQUIP_SLOT1_BASE,
	TRIG_EQUIP_SLOT2_BASE,
)
from ....helpers.dialogs import Dialogs
from ....helpers.pictures import picture_labels
from .shared import editor_fn, write_submenu


# Functions
def write_editor_equipment() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	fn: str = editor_fn(ns, version)

	labels: dict[str, str] = picture_labels({grenade.item_id: grenade.display_name for grenade in GRENADE_TYPES if grenade.item_id})

	## Grenade submenus: grenade (or None to remove), then camo.
	for slot, trig_base in ((1, TRIG_EQUIP_SLOT1_BASE), (2, TRIG_EQUIP_SLOT2_BASE)):
		write_submenu(f"equip_slot{slot}_dialog", f"Grenade {slot}", f"{COST_GRENADE} point", [
			Dialogs.trigger_btn(
				labels.get(grenade.item_id, '{"text":"None"}'),
				f'{{"text":"{COST_GRENADE} point","color":"gold"}}' if grenade.item_id else '{"text":"Free"}',
				trig_base + index,
			)
			for index, grenade in enumerate(GRENADE_TYPES)
		], columns=1)

		picks: str = "\n".join(
			f'execute if score @s {ns}.player.config matches {trig_base + index} run '
			f'data modify storage {ns}:temp editor merge value {{equip_slot{slot}:"{grenade.item_id}",equip_slot{slot}_name:"{grenade.display_name}",equip_slot{slot}_camo:""}}'
			for index, grenade in enumerate(GRENADE_TYPES)
		)
		write_versioned_function(f"multiplayer/editor/pick_equip_slot{slot}", f"""
# Snapshot, apply (None clears the slot), commit.
data modify storage {ns}:temp _ed_bak set from storage {ns}:temp editor
{picks}
execute store success score #ed_ok {ns}.data run function {fn}/commit_check
execute if score #ed_ok {ns}.data matches 0 run return run function {fn}/hub

# None goes back to the hub; otherwise pick a camo (free).
execute if data storage {ns}:temp editor{{equip_slot{slot}:""}} run return run function {fn}/hub
function {fn}/show_equip{slot}_camo_dialog
""")

