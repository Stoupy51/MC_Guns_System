""" The perk submenu: toggling one on or off against the remaining budget. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import COST_PERK, MAX_PERKS, PERKS, TRIG_PERK_BASE, Perk
from ....helpers import MGS_TAG
from ....helpers.dialogs import Dialogs
from ....helpers.table import at_left, blank, text_width
from .shared import editor_fn, write_submenu


# Functions
def write_editor_perks() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	fn: str = editor_fn(ns, version)

	## The effect sits in the label, so a perk is read without hovering it. The picked ones are then marked.
	write_submenu("perks_dialog", "Perks", f"{COST_PERK} point each, {MAX_PERKS} at most", [
		Dialogs.trigger_btn(perk_label(perk, picked=False), '{"text":"Click to toggle on or off"}', TRIG_PERK_BASE + index)
		for index, perk in enumerate(PERKS)
	], columns=1, width=330)
	marks: str = "\n".join(
		f'execute if data storage {ns}:temp editor{{perks:["{perk.perk_id}"]}} run '
		f"data modify storage {ns}:temp dialog.actions[{index}].label set value {perk_label(perk, picked=True)}"
		for index, perk in enumerate(PERKS)
	)
	write_versioned_function("multiplayer/editor/show_perks_dialog_buttons", marks)

	## Toggle a perk, then show the perks dialog again.
	picks: str = "\n".join(
		f'execute if score @s {ns}.player.config matches {TRIG_PERK_BASE + index} run data modify storage {ns}:temp _toggle_perk set value "{perk.perk_id}"'
		for index, perk in enumerate(PERKS)
	)
	write_versioned_function("multiplayer/editor/pick_perk", f"""
{picks}
execute store success score #ed_ok {ns}.data run function {fn}/toggle_perk with storage {ns}:temp

# Overkill changes what the secondary slot holds, so toggling it clears the secondary.
execute if score #ed_ok {ns}.data matches 1 if data storage {ns}:temp {{_toggle_perk:"overkill"}} run function {fn}/clear_secondary

function {fn}/show_perks_dialog
""")

	## Succeeds once the perk was added or removed.
	write_versioned_function("multiplayer/editor/toggle_perk", f"""
$execute if data storage {ns}:temp editor{{perks:["$(_toggle_perk)"]}} run return run function {fn}/remove_perk

execute store result score #perk_count {ns}.data run data get storage {ns}:temp editor.perks
execute if score #perk_count {ns}.data matches {MAX_PERKS}.. run tellraw @s [{MGS_TAG},{{"text":"Max {MAX_PERKS} perks allowed!","color":"red"}}]
execute if score #perk_count {ns}.data matches {MAX_PERKS}.. run return fail

# Snapshot, add, commit (reverts on overflow).
data modify storage {ns}:temp _ed_bak set from storage {ns}:temp editor
$data modify storage {ns}:temp editor.perks append value "$(_toggle_perk)"
return run function {fn}/commit_check
""")

	# Rebuild the list without the toggled perk.
	write_versioned_function("multiplayer/editor/remove_perk", f"""
data modify storage {ns}:temp _remove_iter set from storage {ns}:temp editor.perks
data modify storage {ns}:temp editor.perks set value []
function {fn}/rebuild_perks with storage {ns}:temp
return 1
""")
	write_versioned_function("multiplayer/editor/rebuild_perks", f"""
execute unless data storage {ns}:temp _remove_iter[0] run return 0
data modify storage {ns}:temp _perk_val set from storage {ns}:temp _remove_iter[0]
data remove storage {ns}:temp _remove_iter[0]
$execute unless data storage {ns}:temp {{_perk_val:"$(_toggle_perk)"}} run data modify storage {ns}:temp editor.perks append from storage {ns}:temp _perk_val
function {fn}/rebuild_perks with storage {ns}:temp
""")


def perk_label(perk: Perk, *, picked: bool) -> str:
	""" Button label of a perk in three columns: whether it is picked, its name and what it does. """
	name_width: int = max(text_width(other.display_name) for other in PERKS) + 10
	description_width: int = max(text_width(other.description) for other in PERKS)
	mark: str = '"✅ "' if picked else blank(text_width("✅ "))
	name: str = at_left(f'{{text:"{perk.display_name}",color:"{"green" if picked else "gold"}"}}', name_width)
	return f'["",{mark},{name},{at_left(f'{{text:"{perk.description}",color:"gray"}}', description_width)}]'

