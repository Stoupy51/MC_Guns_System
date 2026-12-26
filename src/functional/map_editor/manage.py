""" The map list actions that need no editing session: settings, duplicate, export and delete. """
# Imports
import json

from stewbeet import JsonDict, Mem, write_versioned_function

from ..core.map_time import MAP_TIMES
from ..helpers import MGS_TAG
from ..helpers.text import Text

# Constants
NO_TIME: str = "unchanged"
""" Value of the time of day input for a map without one. """


# Functions
def write_editor_manage() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	editor: str = f"{ns}:v{version}/maps/editor"
	show_dialog: str = f"function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp"

	# Each dialog is set as a whole, then the macros below fill in the map's own values with `set from`, so no map text ever goes through a macro.
	settings_dialog: JsonDict = {
		"type": "minecraft:confirmation",
		"title": {"text": "Map Settings", "color": "gold", "bold": True},
		"body": [{"type": "minecraft:plain_message", "width": 300, "contents": Text.help(
			"Dimension: any id, like\n`minecraft:overworld`, `mgs:zombies`,\n`minecraft:the_nether` or `minecraft:the_end`.\n\n"
			"Time of Day: painted as the biome of the map\nwhen its next game loads, for this map only.\nThe sky of `mgs:zombies` stays black."
		)}],
		"inputs": [
			{"type": "minecraft:text", "key": "name", "label": "Name", "initial": "", "max_length": 64, "width": 300},
			{"type": "minecraft:text", "key": "description", "label": "Description", "initial": "", "max_length": 256, "width": 300},
			{"type": "minecraft:text", "key": "dimension", "label": "Dimension", "initial": "minecraft:overworld", "max_length": 128, "width": 300},
			{"type": "minecraft:single_option", "key": "time", "label": "Time of Day", "width": 300, "options": [
				{"id": NO_TIME, "display": "Unchanged"},
				*({"id": time.name, "display": {"text": time.label, "color": time.color}} for time in MAP_TIMES),
			]},
			*({"type": "minecraft:text", "key": axis, "label": f"Base {axis.upper()}", "initial": "0", "max_length": 9, "width": 96} for axis in "xyz"),
		],
		"yes": {"label": {"text": "Save", "color": "green"}, "action": {
			"type": "dynamic/run_command",
			"template": f'/function {editor}/settings_apply {{name:"$(name)",description:"$(description)",dimension:"$(dimension)",x:$(x),y:$(y),z:$(z),time:"$(time)"}}',
		}},
		"no": {"label": {"text": "Cancel", "color": "red"}, "action": {"type": "run_command", "command": ""}},
	}
	delete_dialog: JsonDict = {
		"type": "minecraft:confirmation",
		"title": {"text": "Delete Map", "color": "red", "bold": True},
		"body": [{"type": "minecraft:plain_message", "contents": [{"text": "Delete "}, {"text": "", "color": "gold"}, {"text": "?\nThis cannot be undone."}]}],
		"yes": {"label": {"text": "Delete", "color": "red"}, "action": {"type": "run_command", "command": ""}},
		"no": {"label": {"text": "Cancel", "color": "gray"}, "action": {"type": "run_command", "command": ""}},
	}
	export_dialog: JsonDict = {
		"type": "minecraft:notice",
		"title": {"text": "Export Map", "color": "aqua", "bold": True},
		"body": [{"type": "minecraft:plain_message", "width": 400, "contents": Text.help(
			f"Click the box, then Ctrl+A and Ctrl+C.\nTo import the map, paste it after\n`data modify storage {ns}:maps <mode> append value`\n"
			"in a command block or a function,\nsince chat cuts commands at 256 characters."
		)}],
		"inputs": [{"type": "minecraft:text", "key": "map", "label": "Map data", "initial": "", "max_length": 2000000, "width": 400, "multiline": {"max_lines": 512, "height": 200}}],
		"action": {"label": {"text": "Back", "color": "gray"}, "action": {"type": "run_command", "command": ""}},
	}

	## Macro (mode, idx). The target is kept in storage for settings_apply, which only receives the inputs.
	write_versioned_function("maps/editor/settings", f"""
$data modify storage {ns}:temp map_settings.target set value {{mode:"$(mode)",idx:$(idx)}}
data modify storage {ns}:temp dialog set value {json.dumps(settings_dialog)}
$data modify storage {ns}:temp dialog.inputs[0].initial set from storage {ns}:maps $(mode)[$(idx)].name
$data modify storage {ns}:temp dialog.inputs[1].initial set from storage {ns}:maps $(mode)[$(idx)].description
$data modify storage {ns}:temp dialog.inputs[2].initial set from storage {ns}:maps $(mode)[$(idx)].dimension
$data modify storage {ns}:temp dialog.no.action.command set value "/function {editor}/list/$(mode)"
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
$data modify storage {ns}:temp dialog.inputs[3].options[{{id:"$(time)"}}].initial set value true
$data modify storage {ns}:temp dialog.inputs[4].initial set value "$(x)"
$data modify storage {ns}:temp dialog.inputs[5].initial set value "$(y)"
$data modify storage {ns}:temp dialog.inputs[6].initial set value "$(z)"
""")

	write_versioned_function("maps/editor/settings_apply", f"""
$data modify storage {ns}:temp map_settings.fields set value {{name:"$(name)",description:"$(description)",dimension:"$(dimension)",base_coordinates:[$(x),$(y),$(z)],time:"$(time)"}}
data remove storage {ns}:temp map_settings.fields{{time:"{NO_TIME}"}}.time
function {editor}/settings_write with storage {ns}:temp map_settings.target
""")

	write_versioned_function("maps/editor/settings_write", f"""
$function {ns}:v{version}/shared/maps/being_played {{map:"{ns}:maps $(mode)[$(idx)]"}}
execute if score #being_played {ns}.data matches 1 run return run tellraw @s [{MGS_TAG},{{"text":"Not saved: a game is running on this map.","color":"red"}}]

$data remove storage {ns}:maps $(mode)[$(idx)].time
$data modify storage {ns}:maps $(mode)[$(idx)] merge from storage {ns}:temp map_settings.fields
tellraw @s [{MGS_TAG},{{"text":"Map settings saved.","color":"green"}}]
$function {editor}/list/$(mode)
""")

	## Macro (mode, idx): the copy goes at the end, so no index of the list moves under an open editing session.
	write_versioned_function("maps/editor/duplicate", f"""
$data modify storage {ns}:temp _dup.map set from storage {ns}:maps $(mode)[$(idx)]
$data modify storage {ns}:temp _dup.mode set value "$(mode)"
data modify storage {ns}:temp _dup.id set from storage {ns}:temp _dup.map.id
function {editor}/duplicate_id with storage {ns}:temp _dup
$data modify storage {ns}:maps $(mode) append from storage {ns}:temp _dup.map
tellraw @s [{MGS_TAG},{{"text":"Map duplicated as ","color":"green"}},{{"storage":"{ns}:temp","nbt":"_dup.map.id","color":"white"}}]
data remove storage {ns}:temp _dup
$function {editor}/list/$(mode)
""")

	## Macro (mode, id): adds "_copy" until no map of the mode has that id, since games pick maps by id.
	write_versioned_function("maps/editor/duplicate_id", f"""
$data modify storage {ns}:temp _dup.map.id set value "$(id)_copy"
data modify storage {ns}:temp _dup.id set from storage {ns}:temp _dup.map.id
$execute if data storage {ns}:maps $(mode)[{{id:"$(id)_copy"}}] run function {editor}/duplicate_id with storage {ns}:temp _dup
""")

	## Macro (mode, idx). `set string` rejects compounds, so the SNBT text comes from a macro, which prints a compound as compact SNBT.
	write_versioned_function("maps/editor/export", f"""
data modify storage {ns}:temp dialog set value {json.dumps(export_dialog)}
$data modify storage {ns}:temp dialog.action.action.command set value "/function {editor}/list/$(mode)"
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

	write_versioned_function("maps/editor/delete_confirm", f"""
data modify storage {ns}:temp dialog set value {json.dumps(delete_dialog)}
$data modify storage {ns}:temp dialog.body[0].contents[1].text set from storage {ns}:maps $(mode)[$(idx)].name
$data modify storage {ns}:temp dialog.yes.action.command set value "/function {editor}/delete {{idx:$(idx),mode:$(mode)}}"
$data modify storage {ns}:temp dialog.no.action.command set value "/function {editor}/list/$(mode)"
{show_dialog}
""")

	write_versioned_function("maps/editor/delete", f"""
# The maps after it move up one place, and an open session saves to the place its map had.
$execute if entity @a[tag={ns}.map_editor] if data storage {ns}:temp map_edit{{mode:"$(mode)"}} run return run tellraw @s [{MGS_TAG},{{"text":"Not deleted: close the map editor first, a map of this mode is being edited.","color":"red"}}]
$function {ns}:v{version}/shared/maps/being_played {{map:"{ns}:maps $(mode)[$(idx)]"}}
execute if score #being_played {ns}.data matches 1 run return run tellraw @s [{MGS_TAG},{{"text":"Not deleted: a game is running on this map.","color":"red"}}]
$data remove storage {ns}:maps $(mode)[$(idx)]
tellraw @s [{MGS_TAG},{{"text":"Map deleted.","color":"red"}}]

$function {editor}/list/$(mode)
""")

