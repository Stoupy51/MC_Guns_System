""" The magazine-count submenus, guarded on their gun being selected. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import (
	COST_PRIMARY_MAG,
	COST_SECONDARY_MAG,
	TRIG_PRIMARY_MAGS_BASE,
	TRIG_SECONDARY_MAGS_BASE,
)
from ....helpers.dialogs import Dialogs
from .shared import editor_fn, write_submenu


# Functions
def write_editor_mags() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	fn: str = editor_fn(ns, version)

	for prefix, title, trig_base, counts, cost in (
		("primary", "Primary Magazines", TRIG_PRIMARY_MAGS_BASE, range(1, 6), COST_PRIMARY_MAG),
		("secondary", "Secondary Magazines", TRIG_SECONDARY_MAGS_BASE, range(6), COST_SECONDARY_MAG),
	):
		# The hub grays them out without their gun, but triggers can be sent by hand.
		guard: str = f'execute if data storage {ns}:temp editor{{{prefix}:""}} run return run function {fn}/hub'
		write_submenu(f"{prefix}_mags_dialog", title, f"{cost} point per magazine", [
			Dialogs.trigger_btn(
				f'["",{{"text":"{"A" * count}","font":"{ns}:icons","shadow_color":[0,0,0,0]}},{{"text":" x{count}"}}]' if count else '{"text":"No magazine"}',
				f'{{"text":"{count * cost} points","color":"gold"}}' if count else '{"text":"Free"}',
				trig_base + count,
			)
			for count in counts
		], columns=1, guard=guard)

		picks: str = "\n".join(
			f"execute if score @s {ns}.player.config matches {trig_base + count} run data modify storage {ns}:temp editor.{prefix}_mag_count set value {count}"
			for count in counts
		)
		write_versioned_function(f"multiplayer/editor/pick_{prefix}_mags", f"""
{guard}

# Snapshot, apply, commit (reverts on overflow), back to the hub.
data modify storage {ns}:temp _ed_bak set from storage {ns}:temp editor
{picks}
execute store success score #ed_ok {ns}.data run function {fn}/commit_check
function {fn}/hub
""")

