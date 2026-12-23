""" The main loadout page: one row per category plus the save buttons. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import (
	COST_GRENADE,
	COST_PERK,
	COST_PRIMARY_MAG,
	COST_SECONDARY_MAG,
	MAX_PERKS,
	TRIG_HUB,
	TRIG_HUB_EQUIP1,
	TRIG_HUB_EQUIP2,
	TRIG_HUB_KNIFE,
	TRIG_HUB_PERKS,
	TRIG_HUB_PRIMARY,
	TRIG_HUB_PRIMARY_MAGS,
	TRIG_HUB_SECONDARY,
	TRIG_HUB_SECONDARY_MAGS,
	TRIG_SAVE_PRIVATE,
	TRIG_SAVE_PUBLIC,
)
from ....helpers.dialogs import Dialogs
from ....helpers.pictures import PICTURES
from .shared import editor_fn, points_component


# Functions
def write_editor_hub() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	fn: str = editor_fn(ns, version)

	## Hub: the main loadout page (CoD style).

	## Create a new loadout: fresh state, then the hub.
	write_versioned_function("multiplayer/editor/start", f"""
# custom/edit overrides this after calling start.
scoreboard players set @s {ns}.mp.edit_target 0
function {fn}/init_state
function {fn}/hub
""")

	write_versioned_function("multiplayer/editor/hub_base", f"""$data modify storage {ns}:temp dialog set value {{\
type:"minecraft:multi_action",\
title:{{text:"Loadout Editor",color:"gold",bold:true}},\
body:[{{type:"minecraft:plain_message",contents:{points_component(ns)}}}],\
actions:[],\
columns:2,\
pause:false,after_action:"none",\
exit_action:{{label:{{text:"Cancel"}},action:{{type:"run_command",command:"/trigger {ns}.player.config set 4"}}}}\
}}
""")

	def picked(item: str, name: str) -> str:
		return f'["",{PICTURES.component(item)},{{"text":" {name}"}}]'

	def empty(label: str) -> str:
		return f'["",{{"text":"+ ","color":"dark_gray"}},{{"text":"{label}","color":"gray"}}]'

	def hint(text: str) -> str:
		return f'{{"text":"{text}","color":"gray"}}'

	def magazines(field: str, trigger: int, cost: int) -> tuple[str, str]:
		return (
			Dialogs.trigger_btn('{"text":"Magazines","color":"dark_gray"}', '{"text":"Pick the gun first","color":"red"}', TRIG_HUB),
			Dialogs.trigger_btn(f'["","📦 ",{{"text":"Magazines: $({field}_mag_count)"}}]', hint(f"{cost} point each"), trigger),
		)

	## Each row in the order of the grid: the editor field it depends on, its button while that field is empty, then once it is filled.
	rows: list[tuple[str, str, str]] = [
		("primary",
			Dialogs.trigger_btn(empty("Primary weapon"), hint("Required"), TRIG_HUB_PRIMARY),
			Dialogs.trigger_btn(picked("$(primary_full)", "$(primary_name)"), hint("$(primary_scope_name), $(primary_camo_name)\\nClick to change"), TRIG_HUB_PRIMARY)),
		("primary", *magazines("primary", TRIG_HUB_PRIMARY_MAGS, COST_PRIMARY_MAG)),
		("secondary",
			Dialogs.trigger_btn(empty("Secondary weapon"), hint("Optional"), TRIG_HUB_SECONDARY),
			Dialogs.trigger_btn(picked("$(secondary_full)", "$(secondary_name)"), hint("$(secondary_scope_name), $(secondary_camo_name)\\nClick to change"), TRIG_HUB_SECONDARY)),
		("secondary", *magazines("secondary", TRIG_HUB_SECONDARY_MAGS, COST_SECONDARY_MAG)),
		*(
			(f"equip_slot{slot}",
				Dialogs.trigger_btn(empty(f"Grenade {slot}"), hint(f"{COST_GRENADE} point"), trigger),
				Dialogs.trigger_btn(picked(f"$(equip_slot{slot})$(equip_slot{slot}_camo)", f"$(equip_slot{slot}_name)"), hint(f"{COST_GRENADE} point\\nClick to change"), trigger))
			for slot, trigger in ((1, TRIG_HUB_EQUIP1), (2, TRIG_HUB_EQUIP2))
		),
	]
	write_versioned_function("multiplayer/editor/hub_rows", "\n".join(
		f'execute if data storage {ns}:temp editor{{{field}:""}} run data modify storage {ns}:temp dialog.actions append value {unset}\n'
		f'$execute unless data storage {ns}:temp editor{{{field}:""}} run data modify storage {ns}:temp dialog.actions append value {filled}'
		for field, unset, filled in rows
	) + f"""
$data modify storage {ns}:temp dialog.actions append value {Dialogs.trigger_btn(picked("combat_knife$(knife_camo)", "Knife"), hint("$(knife_camo_name) camo, free\\nClick to change"), TRIG_HUB_KNIFE)}
""")
	write_versioned_function("multiplayer/editor/hub_perks", f"""
$data modify storage {ns}:temp dialog.actions append value {Dialogs.trigger_btn(f'["","⭐ ",{{"text":"$(perks)/{MAX_PERKS} perks"}}]', hint(f"{COST_PERK} point each"), TRIG_HUB_PERKS)}
""")

	saves: list[str] = [
		Dialogs.trigger_btn('["","🌍 ",{"text":"Save as Public","color":"green","bold":true}]', '{"text":"Everyone can see and use this loadout"}', TRIG_SAVE_PUBLIC),
		Dialogs.trigger_btn('["","🔒 ",{"text":"Save as Private","color":"yellow","bold":true}]', '{"text":"Only you can see and use this loadout"}', TRIG_SAVE_PRIVATE),
	]
	save_denied: str = Dialogs.trigger_btn('["","💾 ",{"text":"Save","color":"dark_gray"}]', '{"text":"A primary weapon is required","color":"red"}', TRIG_HUB)
	write_versioned_function("multiplayer/editor/hub", f"""
# A state stored before knife camos lacks them, and a missing macro field would fail the rows.
execute unless data storage {ns}:temp editor.knife_camo run data modify storage {ns}:temp editor.knife_camo set value ""
execute unless data storage {ns}:temp editor.knife_camo_name run data modify storage {ns}:temp editor.knife_camo_name set value "Default"

function {fn}/recompute_points
function {fn}/hub_base with storage {ns}:temp _dlg
function {fn}/hub_rows with storage {ns}:temp editor
execute store result storage {ns}:temp _dlg.perks int 1 run data get storage {ns}:temp editor.perks
function {fn}/hub_perks with storage {ns}:temp _dlg

execute if data storage {ns}:temp editor{{primary:""}} run data modify storage {ns}:temp dialog.actions append value {save_denied}
execute unless data storage {ns}:temp editor{{primary:""}} run data modify storage {ns}:temp dialog.actions append value {saves[0]}
execute unless data storage {ns}:temp editor{{primary:""}} run data modify storage {ns}:temp dialog.actions append value {saves[1]}

function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")

