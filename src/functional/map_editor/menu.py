""" Editor scoreboards and storage, the placement advancement and the map list per mode. """
# Imports
from stewbeet import (
	Advancement,
	JsonDict,
	Mem,
	set_json_encoder,
	write_load_file,
	write_versioned_function,
)

from ..helpers.dialogs import Dialogs
from ..map_editor_defs import EDITOR_MODES
from .shared import SEP


# Functions
def write_editor_menu() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_load_file(f"""
scoreboard objectives add {ns}.mp.map_edit dummy
scoreboard objectives add {ns}.mp.map_idx dummy
scoreboard objectives add {ns}.mp.map_mode dummy
scoreboard objectives add {ns}.mp.map_disp dummy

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

	# Used in every list view.
	mode_tabs = ",".join(
		Dialogs.btn(mode_info.name, f"/function {ns}:v{version}/maps/editor/list/{mode_key}", mode_info.color, f"View {mode_info.name} maps")
		for mode_key, mode_info in EDITOR_MODES.items()
	)

	write_versioned_function("maps/editor/menu", f"""
# Multiplayer maps by default.
function {ns}:v{version}/maps/editor/list/multiplayer
""")

	for mode_key, mode_info in EDITOR_MODES.items():
		sk = mode_info.storage_key
		create_btn = Dialogs.btn("+ Create New Map", f"/function {ns}:v{version}/maps/editor/create/{mode_key}", "green", f"Create a new {mode_info.name} map")

		write_versioned_function(f"maps/editor/list/{mode_key}", f"""
tellraw @s {SEP}
tellraw @s ["","       🗺 ",[{{"text":"","color":"gold","bold":true}},{{"text":"Map Editor"}}]," 🗺"]
tellraw @s {SEP}
tellraw @s ["  ",{mode_tabs}]
tellraw @s ""

data modify storage {ns}:temp map_menu.list set from storage {ns}:maps {sk}
data modify storage {ns}:temp map_menu.mode set value "{mode_key}"
scoreboard players set #map_menu_idx {ns}.data 0

execute if data storage {ns}:temp map_menu.list[0] run function {ns}:v{version}/maps/editor/menu_entry
data remove storage {ns}:temp map_menu

execute unless data storage {ns}:maps {sk}[0] run tellraw @s ["  ",{{"text":"No maps created yet.","color":"gray","italic":true}}]

tellraw @s ""
tellraw @s ["  ",{create_btn}]
tellraw @s {SEP}
""")

	# One map per call.
	write_versioned_function("maps/editor/menu_entry", f"""
data modify storage {ns}:temp map_menu.current set from storage {ns}:temp map_menu.list[0]

# Flattened for the macro.
data modify storage {ns}:temp map_menu.name set from storage {ns}:temp map_menu.current.name
data modify storage {ns}:temp map_menu.id set from storage {ns}:temp map_menu.current.id

execute store result storage {ns}:temp map_menu.idx int 1 run scoreboard players get #map_menu_idx {ns}.data

function {ns}:v{version}/maps/editor/menu_entry_display with storage {ns}:temp map_menu

data remove storage {ns}:temp map_menu.list[0]
scoreboard players add #map_menu_idx {ns}.data 1
execute if data storage {ns}:temp map_menu.list[0] run function {ns}:v{version}/maps/editor/menu_entry
""")

	map_args: str = "{idx:$(idx),mode:$(mode)}"
	row_btns: str = '," ",'.join((
		Dialogs.btn("Edit", f"/function {ns}:v{version}/maps/editor/enter {map_args}", "yellow", "Edit this map"),
		Dialogs.btn("Settings", f"/function {ns}:v{version}/maps/editor/settings {map_args}", "aqua", "Name, description and dimension", action="run_command"),
		Dialogs.btn("Duplicate", f"/function {ns}:v{version}/maps/editor/duplicate {map_args}", "green", "Copy this map under a new id", action="run_command"),
		Dialogs.btn("Export", f"/function {ns}:v{version}/maps/editor/export {map_args}", "light_purple", "Show this map's data, ready to copy", action="run_command"),
		Dialogs.btn("Delete", f"/function {ns}:v{version}/maps/editor/delete_confirm {map_args}", "red", "Delete this map", action="run_command"),
	))
	write_versioned_function("maps/editor/menu_entry_display", f"""
$tellraw @s ["  ",{{"text":"$(name)","color":"white"}},{{"text":" ($(id))","color":"gray"}}," ",{row_btns}]
""")

	for mode_key, mode_info in EDITOR_MODES.items():
		sk = mode_info.storage_key
		create_snbt = r"id:'my_map',name:'My Map',description:'A new map',dimension:'minecraft:overworld',base_coordinates:[0,64,0],start_commands:[],respawn_commands:[]"
		back_btn = Dialogs.btn("◀ Back", f"/function {ns}:v{version}/maps/editor/list/{mode_key}", "yellow", "Back to map list")

		write_versioned_function(f"maps/editor/create/{mode_key}", f"""
tellraw @s {SEP}
tellraw @s ["","  📝 ",[{{"text":"","color":"gold","bold":true}},{{"text":"Create New {mode_info.name} Map"}}]]
tellraw @s {SEP}
tellraw @s {{"text":"Run this command to create a new map:","color":"yellow"}}
tellraw @s [{{"text":"","color":"aqua","hover_event":{{"action":"show_text","value":"Click to paste the command"}},"click_event":{{"action":"suggest_command","command":"/data modify storage {ns}:maps {sk} append value {{{create_snbt}}}"}}}},"/data modify storage {ns}:maps {sk} append value {{...}}"]
tellraw @s ["  ",{{"text":"⬆ Click to paste the command, then edit the id/name/description.","color":"gray","italic":true}}]
tellraw @s ["  ",{{"text":"dimension: minecraft:overworld, {ns}:zombies or any other, also changed later from Settings in the map list.","color":"gray","italic":true}}]
tellraw @s ""
tellraw @s ["  ",{back_btn}]
tellraw @s {SEP}
""")

