""" The map menu actions that need no editing session: create, settings, duplicate, export and delete. """
# Imports
import json

from stewbeet import JsonDict, Mem, write_versioned_function

from ...config.catalogs import TRIG_MAP_BASE, TRIG_MAP_LIST_BASE, TRIG_MAP_PAGE
from ..core.map_time import MAP_TIMES
from ..helpers import MGS_TAG
from ..helpers.text import Text
from ..map_editor_defs import EDITOR_MODES

# Constants
NO_TIME: str = "unchanged"
""" Value of the time of day input for a map without one. """
FORM_ARGS: str = 'name:"$(name)",description:"$(description)",dimension:"$(dimension)",x:$(x),y:$(y),z:$(z),time:"$(time)"'
""" What the settings and creation forms send. """
FORM_FIELDS: str = 'name:"$(name)",description:"$(description)",dimension:"$(dimension)",base_coordinates:[$(x),$(y),$(z)],time:"$(time)"'
""" The same as a map stores it. """


# Functions
def write_editor_manage() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	editor: str = f"{ns}:v{version}/maps/editor"
	trigger: str = f"/trigger {ns}.player.config set"
	show_dialog: str = f"function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp"
	show_page: str = f"function {editor}/map/page with storage {ns}:temp map_menu"
	to_page: JsonDict = {"type": "run_command", "command": f"{trigger} {TRIG_MAP_PAGE}"}

	# Each dialog is set as a whole, then the macros below fill in the map's own values with `set from`, so no map text ever goes through a macro.
	form_help: str = (
		"Dimension: any id, like\n`minecraft:overworld`, `mgs:zombies`,\n`minecraft:the_nether` or `minecraft:the_end`.\n\n"
		"Time of Day: painted as the biome of the map\nwhen its next game loads, for this map only.\nThe sky of `mgs:zombies` stays black."
	)
	settings_dialog: JsonDict = {
		"type": "minecraft:confirmation",
		"title": {"text": "Map Settings", "color": "gold", "bold": True},
		"body": [{"type": "minecraft:plain_message", "width": 300, "contents": Text.help(form_help)}],
		"inputs": [
			{"type": "minecraft:text", "key": "name", "label": "Name", "initial": "", "max_length": 128, "width": 300},
			{"type": "minecraft:text", "key": "description", "label": "Description", "initial": "", "max_length": 256, "width": 300},
			{"type": "minecraft:text", "key": "dimension", "label": "Dimension", "initial": "minecraft:overworld", "max_length": 128, "width": 300},
			{"type": "minecraft:single_option", "key": "time", "label": "Time of Day", "width": 300, "options": [
				{"id": NO_TIME, "display": "Unchanged"},
				*({"id": time.name, "display": {"text": time.label, "color": time.color}} for time in MAP_TIMES),
			]},
			*({"type": "minecraft:text", "key": axis, "label": f"Base {axis.upper()}", "initial": "0", "max_length": 9, "width": 96} for axis in "xyz"),
		],
		"pause": False,
		"after_action": "none",
		"yes": {"label": {"text": "Save", "color": "green"}, "action": {"type": "dynamic/run_command", "template": f"/function {editor}/settings_apply {{{FORM_ARGS}}}"}},
		"no": {"label": {"text": "Cancel", "color": "red"}, "action": to_page},
	}
	delete_dialog: JsonDict = {
		"type": "minecraft:confirmation",
		"title": {"text": "Delete Map", "color": "red", "bold": True},
		"body": [{"type": "minecraft:plain_message", "contents": [{"text": "Delete "}, {"text": "", "color": "gold"}, {"text": "?\nThis cannot be undone."}]}],
		"pause": False,
		"after_action": "none",
		"yes": {"label": {"text": "Delete", "color": "red"}, "action": {"type": "run_command", "command": f'/function {editor}/on_selected {{run:"delete"}}'}},
		"no": {"label": {"text": "Cancel", "color": "gray"}, "action": to_page},
	}
	export_dialog: JsonDict = {
		"type": "minecraft:notice",
		"title": {"text": "Export Map", "color": "aqua", "bold": True},
		"body": [{"type": "minecraft:plain_message", "width": 400, "contents": Text.help(
			f"Click the box, then Ctrl+A and Ctrl+C.\nTo import the map, paste it after\n`data modify storage {ns}:maps <mode> append value`\n"
			"in a command block or a function,\nsince chat cuts commands at 256 characters."
		)}],
		"inputs": [{"type": "minecraft:text", "key": "map", "label": "Map data", "initial": "", "max_length": 2000000, "width": 400, "multiline": {"max_lines": 512, "height": 200}}],
		"pause": False,
		"after_action": "none",
		"action": {"label": {"text": "Back", "color": "gray"}, "action": to_page},
	}

	for index, (mode_key, mode_info) in enumerate(EDITOR_MODES.items()):
		name_input, *other_inputs = settings_dialog["inputs"]
		create_dialog: JsonDict = settings_dialog | {
			"title": {"text": f"New {mode_info.name} Map", "color": "gold", "bold": True},
			"body": [{"type": "minecraft:plain_message", "width": 300, "contents": Text.help(f"Id: names the map in games and leaderboards.\nIt cannot be changed later.\n\n{form_help}")}],
			"inputs": [
				name_input | {"initial": "My Map"},
				{"type": "minecraft:text", "key": "id", "label": "Id", "initial": "my_map", "max_length": 64, "width": 300},
				*other_inputs,
			],
			"yes": {"label": {"text": "Create", "color": "green"}, "action": {
				"type": "dynamic/run_command",
				"template": f'/function {editor}/create_apply {{mode:"{mode_key}",id:"$(id)",{FORM_ARGS}}}',
			}},
			"no": {"label": {"text": "Cancel", "color": "red"}, "action": {"type": "run_command", "command": f"{trigger} {TRIG_MAP_LIST_BASE + index}"}},
		}
		write_versioned_function(f"maps/editor/create/{mode_key}", f"""
data modify storage {ns}:temp dialog set value {json.dumps(create_dialog)}

# The base is where the player stands.
data modify storage {ns}:temp dialog.inputs[{{key:"dimension"}}].initial set from entity @s Dimension
data modify storage {ns}:temp map_settings.base set value {{time:"{NO_TIME}"}}
execute store result storage {ns}:temp map_settings.base.x int 1 run data get entity @s Pos[0]
execute store result storage {ns}:temp map_settings.base.y int 1 run data get entity @s Pos[1]
execute store result storage {ns}:temp map_settings.base.z int 1 run data get entity @s Pos[2]
function {editor}/settings_base with storage {ns}:temp map_settings.base
{show_dialog}
""")

	write_versioned_function("maps/editor/create_apply", f"""
$data modify storage {ns}:temp _new_map set value {{mode:"$(mode)",id:"$(id)",map:{{{FORM_FIELDS},start_commands:[],respawn_commands:[]}}}}
data remove storage {ns}:temp _new_map.map{{time:"{NO_TIME}"}}.time
function {editor}/add with storage {ns}:temp _new_map
""")

	write_versioned_function("maps/editor/map/duplicate", f"""
$data modify storage {ns}:temp _new_map.map set from storage {ns}:maps $(mode)[$(idx)]
$data modify storage {ns}:temp _new_map.mode set value "$(mode)"
data modify storage {ns}:temp _new_map.id set from storage {ns}:temp _new_map.map.id
function {editor}/copy_name with storage {ns}:temp _new_map.map
function {editor}/add with storage {ns}:temp _new_map
""")

	## Macro (name): a name with a double quote makes it fail, and the copy keeps that name.
	write_versioned_function("maps/editor/copy_name", f'$data modify storage {ns}:temp _new_map.map.name set value "$(name) (copy)"')

	## Macro (mode, id): adds "_copy" until no map of the mode has that id, since games pick maps by id.
	## The map goes at the end, so no index of the list moves under an open editing session.
	write_versioned_function("maps/editor/add", f"""
$data modify storage {ns}:temp _new_map.id set value "$(id)_copy"
$execute if data storage {ns}:maps $(mode)[{{id:"$(id)"}}] run return run function {editor}/add with storage {ns}:temp _new_map

$data modify storage {ns}:temp _new_map.map.id set value "$(id)"
$data modify storage {ns}:maps $(mode) append from storage {ns}:temp _new_map.map
scoreboard players add #maps_revision {ns}.data 1
data modify storage {ns}:temp map_menu.notice set value [{{"text":"Map added as ","color":"green"}},{{"text":"","color":"white"}}]
data modify storage {ns}:temp map_menu.notice[1].text set from storage {ns}:temp _new_map.map.id

# Then the page of the last map of its mode.
$execute store result score @s {ns}.ed.map if data storage {ns}:maps $(mode)[]
{"\n".join(
	f'execute if data storage {ns}:temp _new_map{{mode:"{mode_key}"}} run scoreboard players add @s {ns}.ed.map {TRIG_MAP_BASE + 1000 * index - 1}'
	for index, mode_key in enumerate(EDITOR_MODES)
)}
data remove storage {ns}:temp _new_map
function {editor}/on_selected {{run:"page"}}
""")

	write_versioned_function("maps/editor/map/settings", f"""
data modify storage {ns}:temp dialog set value {json.dumps(settings_dialog)}
$data modify storage {ns}:temp dialog.inputs[{{key:"name"}}].initial set from storage {ns}:maps $(mode)[$(idx)].name
$data modify storage {ns}:temp dialog.inputs[{{key:"description"}}].initial set from storage {ns}:maps $(mode)[$(idx)].description
$data modify storage {ns}:temp dialog.inputs[{{key:"dimension"}}].initial set from storage {ns}:maps $(mode)[$(idx)].dimension
$execute store result storage {ns}:temp map_settings.base.x int 1 run data get storage {ns}:maps $(mode)[$(idx)].base_coordinates[0]
$execute store result storage {ns}:temp map_settings.base.y int 1 run data get storage {ns}:maps $(mode)[$(idx)].base_coordinates[1]
$execute store result storage {ns}:temp map_settings.base.z int 1 run data get storage {ns}:maps $(mode)[$(idx)].base_coordinates[2]
data modify storage {ns}:temp map_settings.base.time set value "{NO_TIME}"
$data modify storage {ns}:temp map_settings.base.time set from storage {ns}:maps $(mode)[$(idx)].time
function {editor}/settings_base with storage {ns}:temp map_settings.base
{show_dialog}
""")

	## Macro (x, y, z, time): a dialog text input only takes a string, which a macro makes of the integers.
	write_versioned_function("maps/editor/settings_base", f"""
$data modify storage {ns}:temp dialog.inputs[{{key:"time"}}].options[{{id:"$(time)"}}].initial set value true
$data modify storage {ns}:temp dialog.inputs[{{key:"x"}}].initial set value "$(x)"
$data modify storage {ns}:temp dialog.inputs[{{key:"y"}}].initial set value "$(y)"
$data modify storage {ns}:temp dialog.inputs[{{key:"z"}}].initial set value "$(z)"
""")

	write_versioned_function("maps/editor/settings_apply", f"""
$data modify storage {ns}:temp map_settings.fields set value {{{FORM_FIELDS}}}
data remove storage {ns}:temp map_settings.fields{{time:"{NO_TIME}"}}.time
function {editor}/on_selected {{run:"settings_write"}}
""")

	write_versioned_function("maps/editor/map/settings_write", f"""
$function {ns}:v{version}/shared/maps/being_played {{map:"{ns}:maps $(mode)[$(idx)]"}}
data modify storage {ns}:temp map_menu.notice set value {{"text":"Not saved: a game is running on this map.","color":"red"}}
execute if score #being_played {ns}.data matches 1 run return run {show_page}

$data remove storage {ns}:maps $(mode)[$(idx)].time
$data modify storage {ns}:maps $(mode)[$(idx)] merge from storage {ns}:temp map_settings.fields
scoreboard players add #maps_revision {ns}.data 1
data modify storage {ns}:temp map_menu.notice set value {{"text":"Map settings saved.","color":"green"}}
{show_page}
""")

	## Macro (mode, idx). `set string` rejects compounds, so the SNBT text comes from a macro, which prints a compound as compact SNBT.
	write_versioned_function("maps/editor/map/export", f"""
data modify storage {ns}:temp dialog set value {json.dumps(export_dialog)}
$data modify storage {ns}:temp _export.map set from storage {ns}:maps $(mode)[$(idx)]
scoreboard players set #export_ok {ns}.data 0
execute store result score #export_ok {ns}.data run function {editor}/export_text with storage {ns}:temp _export
execute if score #export_ok {ns}.data matches 1 run data remove storage {ns}:temp _export
execute if score #export_ok {ns}.data matches 1 run return run {show_dialog}

# Macro values are pasted raw: an apostrophe in a text, or a double quote (which makes the game print that text in single quotes), ends the single quotes wrapping the value.
# No command turns a compound into an escaped string, so chat and logs/latest.log get the map instead.
tellraw @s [{MGS_TAG},{{"text":"This map has a text with an apostrophe or a double quote, so it is printed below and in logs/latest.log instead.","color":"yellow"}}]
tellraw @s {{"storage":"{ns}:temp","nbt":"_export.map","color":"white"}}
data remove storage {ns}:temp _export
""")

	write_versioned_function("maps/editor/export_text", f"""
$data modify storage {ns}:temp dialog.inputs[0].initial set value '$(map)'
return 1
""")

	write_versioned_function("maps/editor/map/delete_confirm", f"""
data modify storage {ns}:temp dialog set value {json.dumps(delete_dialog)}
$data modify storage {ns}:temp dialog.body[0].contents[1].text set from storage {ns}:maps $(mode)[$(idx)].name
{show_dialog}
""")

	write_versioned_function("maps/editor/map/delete", f"""
# The maps after it move up one place, and an open session saves to the place its map had.
data modify storage {ns}:temp map_menu.notice set value {{"text":"Not deleted: close the map editor first, a map of this mode is being edited.","color":"red"}}
$execute if entity @a[tag={ns}.map_editor] if data storage {ns}:temp map_edit{{mode:"$(mode)"}} run return run {show_page}

$function {ns}:v{version}/shared/maps/being_played {{map:"{ns}:maps $(mode)[$(idx)]"}}
data modify storage {ns}:temp map_menu.notice set value {{"text":"Not deleted: a game is running on this map.","color":"red"}}
execute if score #being_played {ns}.data matches 1 run return run {show_page}

$data remove storage {ns}:maps $(mode)[$(idx)]
scoreboard players add #maps_revision {ns}.data 1
data modify storage {ns}:temp map_menu.notice set value {{"text":"Map deleted.","color":"red"}}
$function {editor}/list/$(mode)

# The page another operator has open may be of a map that moved: its buttons bring back the list.
scoreboard players reset @a {ns}.ed.map
""")

