""" Editor scoreboards and storage, the placement advancement, and the menu before a session: the maps of a mode, then the page of one map. """
# Imports
import json

from stewbeet import (
	Advancement,
	JsonDict,
	Mem,
	set_json_encoder,
	write_load_file,
	write_versioned_function,
)

from ...config.catalogs import TRIG_MAP_BASE, TRIG_MAP_CREATE_BASE, TRIG_MAP_LIST_BASE, TRIG_MAP_PAGE
from ..helpers.dialogs import Dialogs
from ..helpers.text import Text
from ..map_editor_defs import EDITOR_MODES


# Functions
def write_editor_menu() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_load_file(f"""
scoreboard objectives add {ns}.mp.map_edit dummy
scoreboard objectives add {ns}.mp.map_idx dummy
scoreboard objectives add {ns}.mp.map_mode dummy
scoreboard objectives add {ns}.mp.map_disp dummy

# The map whose page a player opened last, as the trigger opening it.
scoreboard objectives add {ns}.ed.map dummy

# Shared with the class menu.
scoreboard objectives add {ns}.class_menu minecraft.used:minecraft.warped_fungus_on_a_stick
""")

	storage_init_lines = "\n".join(
		f'execute unless data storage {ns}:maps {mode_info.storage_key} run data modify storage {ns}:maps {mode_info.storage_key} set value []'
		for mode_info in EDITOR_MODES.values()
	)
	write_load_file(f"""
{storage_init_lines}
""")

	# Detects egg placement.
	adv: JsonDict = {
		"criteria": {
			"requirement": {
				"trigger": "minecraft:item_used_on_block",
				"conditions": {
					"location": {
						"type": "minecraft:match_tool",
						"predicate": {
							"predicates": {
								"minecraft:custom_data": {ns: {"editor": True}}
							}
						}
					}
				}
			}
		},
		"rewards": {
			"function": f"{ns}:v{version}/maps/editor/on_place"
		}
	}
	Mem.ctx.data[ns].advancements[f"v{version}/maps/editor/on_place"] = set_json_encoder(Advancement(adv), max_level=-1)

	write_map_lists(ns, version)
	write_map_page(ns, version)


def write_map_lists(ns: str, version: str) -> None:
	""" Write the entry point of the menu's triggers, and the list of each mode. """
	editor: str = f"{ns}:v{version}/maps/editor"
	config: str = f"{ns}.player.config"

	write_versioned_function("maps/editor/menu", "".join(f"""
execute if score @s {config} matches {TRIG_MAP_LIST_BASE + index} run return run function {editor}/list/{mode_key}
execute if score @s {config} matches {TRIG_MAP_CREATE_BASE + index} run return run function {editor}/create/{mode_key}
""" for index, mode_key in enumerate(EDITOR_MODES)) + f"""
execute if score @s {config} matches {TRIG_MAP_PAGE + 1} run return run function {editor}/on_selected {{run:"settings"}}
execute if score @s {config} matches {TRIG_MAP_PAGE + 2} run return run function {editor}/on_selected {{run:"export"}}
execute if score @s {config} matches {TRIG_MAP_PAGE + 3} run return run function {editor}/on_selected {{run:"delete_confirm"}}

execute if score @s {config} matches {TRIG_MAP_BASE}.. run scoreboard players operation @s {ns}.ed.map = @s {config}
function {editor}/on_selected {{run:"page"}}
""")

	for index, (mode_key, mode_info) in enumerate(EDITOR_MODES.items()):
		maps: str = f"{ns}:maps {mode_info.storage_key}"
		tabs: str = ',"  ",'.join(
			Dialogs.btn(other.name, f"/trigger {config} set {TRIG_MAP_LIST_BASE + i}", other.color if other is mode_info else "gray", f"View {other.name} maps", action="run_command")
			for i, other in enumerate(EDITOR_MODES.values())
		)
		list_dialog: JsonDict = {
			"type": "minecraft:multi_action",
			"title": Text.split_emoji("🗺 Map Editor 🗺", color="gold", bold=True),
			"body": [
				{"type": "minecraft:plain_message", "width": 300, "contents": json.loads(f'["",{tabs}]')},
				{"type": "minecraft:plain_message", "width": 300, "contents": {"text": "Pick a map to edit it or change its settings", "color": "gray"}},
			],
			"actions": [],
			"columns": 3,
			"pause": False,
			"after_action": "none",
			"exit_action": Dialogs.dialog_back_action("config", tooltip="Return to the configuration menu"),
		}
		create_btn: JsonDict = Dialogs.dialog_run_btn("+ New Map", f"/trigger {config} set {TRIG_MAP_CREATE_BASE + index}", f"Create a {mode_info.name} map where you stand")

		write_versioned_function(f"maps/editor/list/{mode_key}", f"""
data modify storage {ns}:temp dialog set value {json.dumps(list_dialog, ensure_ascii=False)}
execute unless data storage {maps}[0] run data modify storage {ns}:temp dialog.body[1].contents set value {{"text":"No maps created yet.","color":"gray"}}

data modify storage {ns}:temp map_menu.maps set from storage {maps}
scoreboard players set #map_page {ns}.data {TRIG_MAP_BASE + 1000 * index}
execute if data storage {ns}:temp map_menu.maps[0] run function {editor}/list_entry
data modify storage {ns}:temp dialog.actions append value {json.dumps(create_btn, ensure_ascii=False)}
function {editor}/show_menu
""")

	# One map per call. Its texts are set from storage, since a quote in one would break a macro.
	write_versioned_function("maps/editor/list_entry", f"""
data modify storage {ns}:temp dialog.actions append value {{label:{{"text":""}},tooltip:[{{"text":"","color":"aqua"}},{{"text":"\\n"}},{{"text":"","color":"gray"}}],action:{{type:"run_command",command:""}}}}
data modify storage {ns}:temp dialog.actions[-1].label.text set from storage {ns}:temp map_menu.maps[0].name
data modify storage {ns}:temp dialog.actions[-1].tooltip[0].text set from storage {ns}:temp map_menu.maps[0].id
data modify storage {ns}:temp dialog.actions[-1].tooltip[2].text set from storage {ns}:temp map_menu.maps[0].description
execute store result storage {ns}:temp map_menu.page int 1 run scoreboard players get #map_page {ns}.data
function {editor}/list_entry_page with storage {ns}:temp map_menu

data remove storage {ns}:temp map_menu.maps[0]
scoreboard players add #map_page {ns}.data 1
execute if data storage {ns}:temp map_menu.maps[0] run function {editor}/list_entry
""")
	write_versioned_function("maps/editor/list_entry_page", f'$data modify storage {ns}:temp dialog.actions[-1].action.command set value "/trigger {config} set $(page)"')

	## The list or the page of a map, under it what the last click did or why it was refused.
	write_versioned_function("maps/editor/show_menu", f"""
execute if data storage {ns}:temp map_menu.notice run data modify storage {ns}:temp dialog.body append value {{type:"minecraft:plain_message",width:300,contents:""}}
execute if data storage {ns}:temp map_menu.notice run data modify storage {ns}:temp dialog.body[-1].contents set from storage {ns}:temp map_menu.notice
data remove storage {ns}:temp map_menu
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")


def write_map_page(ns: str, version: str) -> None:
	""" Write the page of one map, and `on_selected`, which the buttons of its dialogs run. """
	editor: str = f"{ns}:v{version}/maps/editor"
	trigger: str = f"/trigger {ns}.player.config set"

	## Macro (run): runs a function of maps/editor/map/ with the mode and idx of the map whose page the player opened last.
	write_versioned_function("maps/editor/on_selected", f"""
execute unless score @s {ns}.ed.map matches {TRIG_MAP_BASE}.. run return run function {editor}/list/{next(iter(EDITOR_MODES))}

{"\n".join(
	f'execute if score @s {ns}.ed.map matches {TRIG_MAP_BASE + 1000 * index}..{TRIG_MAP_BASE + 1000 * index + 999} run data modify storage {ns}:temp map_menu merge value {{mode:"{mode_key}",list:{TRIG_MAP_LIST_BASE + index}}}'
	for index, mode_key in enumerate(EDITOR_MODES)
)}
scoreboard players operation #map_idx {ns}.data = @s {ns}.ed.map
execute store result storage {ns}:temp map_menu.idx int 1 run scoreboard players operation #map_idx {ns}.data %= #1000 {ns}.data
$function {editor}/map/$(run) with storage {ns}:temp map_menu
""")

	map_dialog: JsonDict = {
		"type": "minecraft:multi_action",
		"title": [{"text": "🗺 "}, {"text": "", "color": "gold", "bold": True}],
		"body": [{"type": "minecraft:plain_message", "width": 300, "contents": [
			{"text": ""},
			{"text": "\nId: ", "color": "gray"}, {"text": "", "color": "aqua"},
			{"text": "\nDimension: ", "color": "gray"}, {"text": "", "color": "aqua"},
		]}],
		"actions": [
			Dialogs.dialog_run_btn("📝 Edit", f'/function {editor}/on_selected {{run:"enter"}}', "Place its elements, or join whoever is doing it", "yellow"),
			Dialogs.dialog_run_btn("⚙ Settings", f"{trigger} {TRIG_MAP_PAGE + 1}", "Name, description, dimension, time of day and base", "aqua"),
			Dialogs.dialog_run_btn("📄 Duplicate", f'/function {editor}/on_selected {{run:"duplicate"}}', "Copy this map under a new id", "green"),
			Dialogs.dialog_run_btn("📋 Export", f"{trigger} {TRIG_MAP_PAGE + 2}", "Show this map's data, ready to copy", "light_purple"),
			Dialogs.dialog_run_btn("🗑 Delete", f"{trigger} {TRIG_MAP_PAGE + 3}", "Asks you first", "red"),
		],
		"columns": 1,
		"pause": False,
		"after_action": "none",
		"exit_action": Dialogs.dialog_run_btn("◀ Back", "", "Back to the map list", "gray"),
	}
	## Macro (mode, idx, list), from on_selected.
	write_versioned_function("maps/editor/map/page", f"""
$execute unless data storage {ns}:maps $(mode)[$(idx)] run return run function {editor}/list/$(mode)

data modify storage {ns}:temp dialog set value {json.dumps(map_dialog, ensure_ascii=False)}
$data modify storage {ns}:temp dialog.title[1].text set from storage {ns}:maps $(mode)[$(idx)].name
$data modify storage {ns}:temp dialog.body[0].contents[0].text set from storage {ns}:maps $(mode)[$(idx)].description
$data modify storage {ns}:temp dialog.body[0].contents[2].text set from storage {ns}:maps $(mode)[$(idx)].id
data modify storage {ns}:temp dialog.body[0].contents[4].text set value "minecraft:overworld"
$data modify storage {ns}:temp dialog.body[0].contents[4].text set from storage {ns}:maps $(mode)[$(idx)].dimension
$data modify storage {ns}:temp dialog.exit_action.action.command set value "{trigger} $(list)"
function {editor}/show_menu
""")

