""" The empty editor state, the editor's function path and the dialog skeleton its submenus are poured into. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import PICK10_TOTAL


# Functions
# Display fields default to readable values, so hub rows always render.
def empty_state() -> str:
	return (
		'{primary:"",primary_name:"None",primary_mag:"",primary_mag_count:1,'
		'primary_scope:"",primary_scope_name:"Iron Sights",primary_camo:"",primary_camo_name:"Default",primary_full:"",'
		'secondary:"",secondary_name:"None",secondary_mag:"",secondary_mag_count:0,'
		'secondary_scope:"",secondary_scope_name:"Iron Sights",secondary_camo:"",secondary_camo_name:"Default",secondary_full:"",'
		'equip_slot1:"",equip_slot1_name:"None",equip_slot1_camo:"",'
		'equip_slot2:"",equip_slot2_name:"None",equip_slot2_camo:"",'
		'knife_camo:"",knife_camo_name:"Default",'
		'perks:[]}'
	)


def editor_fn(ns: str, version: str) -> str:
	""" Return the versioned function path every editor cross-reference is written against.

	>>> editor_fn("mgs", "1.0.0")
	'mgs:v1.0.0/multiplayer/editor'
	"""
	return f"{ns}:v{version}/multiplayer/editor"


def points_component(ns: str) -> str:
	""" Macro component of the budget: a loaded bullet per point left, an empty one per point spent. """
	return (
		f'["",{{"text":"$(pips)","font":"{ns}:icons","shadow_color":[0,0,0,0]}},'
		f'"  ",{{"text":"$(pts)","color":"gold","bold":true}},{{"text":"/{PICK10_TOTAL} points left","color":"gray"}}]'
	)


def write_submenu(name: str, title: str, hint: str, buttons: list[str], columns: int = 2, width: int = 150, guard: str = "") -> None:
	""" Write show_<name>, a submenu of the editor: the shared skeleton, then its own buttons.

	Args:
		hint:    One line under the points, about what is picked here.
		buttons: SNBT of each one; a macro variable in them reads the editor state.
		width:   Of a button, in screen pixels.
		guard:   Line run first, to go back when the submenu does not apply.
	"""
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	fn: str = editor_fn(ns, version)
	write_versioned_function(f"multiplayer/editor/show_{name}", f"""
{guard}
function {fn}/recompute_points
data modify storage {ns}:temp _dlg merge value {{title:'{{text:"{title}",color:"gold",bold:true}}',hint:'{{text:"{hint}",color:"gray"}}',columns:{columns}}}
function {fn}/submenu_base with storage {ns}:temp _dlg
function {fn}/show_{name}_buttons with storage {ns}:temp editor
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")
	write_versioned_function(f"multiplayer/editor/show_{name}_buttons", "\n".join([
		*(f"{'$' if '$(' in button else ''}data modify storage {ns}:temp dialog.actions append value {button}" for button in buttons),
		f"data modify storage {ns}:temp dialog.actions[].width set value {width}",
	]))

