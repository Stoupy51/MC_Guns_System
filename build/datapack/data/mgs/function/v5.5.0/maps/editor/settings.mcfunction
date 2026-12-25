
#> mgs:v5.5.0/maps/editor/settings
#
# @within	mgs:v5.5.0/dialog/close_then
#			string in mgs:v5.5.0/maps/editor/menu_entry_display {idx:$(idx),mode:$(mode)}
#
# @args		mode (unknown)
#			idx (unknown)
#

$data modify storage mgs:temp map_settings.target set value {mode:"$(mode)",idx:$(idx)}
data modify storage mgs:temp dialog set value {"type": "minecraft:confirmation", "title": {"translate": "mgs.map_settings","fallback": "Map Settings", "color": "gold", "bold": true}, "body": [{"type": "minecraft:plain_message", "width": 300, "contents": [[{"translate": "mgs.dimension_any_id_like","fallback": "Dimension: any id, like", "color": "gray"}, "\n"], {"translate": "mgs.minecraft_overworld","fallback": "minecraft:overworld", "color": "green"}, {"text": ", ", "color": "gray"}, {"translate": "mgs_zombies","fallback": "mgs:zombies", "color": "green"}, {"text": ",\n", "color": "gray"}, {"translate": "mgs.minecraft_the_nether","fallback": "minecraft:the_nether", "color": "green"}, {"text": " or ", "color": "gray"}, {"translate": "mgs.minecraft_the_end","fallback": "minecraft:the_end", "color": "green"}, {"translate": "mgs.time_of_day_painted_as_the_biome_of_the_mapwhen_its_next_game_lo","fallback": ".\n\nTime of Day: painted as the biome of the map\nwhen its next game loads, for this map only.\nThe sky of ", "color": "gray"}, {"translate": "mgs_zombies","fallback": "mgs:zombies", "color": "green"}, [{"text":" ", "color": "gray"}, {"translate": "mgs.stays_black","fallback": "stays black."}]]}], "inputs": [{"type": "minecraft:text", "key": "name", "label": "Name", "initial": "", "max_length": 64, "width": 300}, {"type": "minecraft:text", "key": "description", "label": "Description", "initial": "", "max_length": 256, "width": 300}, {"type": "minecraft:text", "key": "dimension", "label": "Dimension", "initial": "minecraft:overworld", "max_length": 128, "width": 300}, {"type": "minecraft:single_option", "key": "time", "label": "Time of Day", "width": 300, "options": [{"id": "unchanged", "display": "Unchanged"}, {"id": "sunrise", "display": {"translate": "mgs.sunrise","fallback": "Sunrise", "color": "yellow"}}, {"id": "day", "display": {"translate": "mgs.day","fallback": "Day", "color": "aqua"}}, {"id": "sunset", "display": {"translate": "mgs.sunset","fallback": "Sunset", "color": "gold"}}, {"id": "night", "display": {"translate": "mgs.night","fallback": "Night", "color": "#a0b0ff"}}]}, {"type": "minecraft:text", "key": "x", "label": "Base X", "initial": "0", "max_length": 9, "width": 96}, {"type": "minecraft:text", "key": "y", "label": "Base Y", "initial": "0", "max_length": 9, "width": 96}, {"type": "minecraft:text", "key": "z", "label": "Base Z", "initial": "0", "max_length": 9, "width": 96}], "yes": {"label": {"translate": "mgs.save","fallback": "Save", "color": "green"}, "action": {"type": "dynamic/run_command", "template": "/function mgs:v5.5.0/maps/editor/settings_apply {name:\"$(name)\",description:\"$(description)\",dimension:\"$(dimension)\",x:$(x),y:$(y),z:$(z),time:\"$(time)\"}"}}, "no": {"label": {"translate": "mgs.cancel","fallback": "Cancel", "color": "red"}, "action": {"type": "run_command", "command": ""}}}
$data modify storage mgs:temp dialog.inputs[0].initial set from storage mgs:maps $(mode)[$(idx)].name
$data modify storage mgs:temp dialog.inputs[1].initial set from storage mgs:maps $(mode)[$(idx)].description
$data modify storage mgs:temp dialog.inputs[2].initial set from storage mgs:maps $(mode)[$(idx)].dimension
$data modify storage mgs:temp dialog.no.action.command set value "/function mgs:v5.5.0/maps/editor/list/$(mode)"
$execute store result storage mgs:temp map_settings.base.x int 1 run data get storage mgs:maps $(mode)[$(idx)].base_coordinates[0]
$execute store result storage mgs:temp map_settings.base.y int 1 run data get storage mgs:maps $(mode)[$(idx)].base_coordinates[1]
$execute store result storage mgs:temp map_settings.base.z int 1 run data get storage mgs:maps $(mode)[$(idx)].base_coordinates[2]
data modify storage mgs:temp map_settings.base.time set value "unchanged"
$data modify storage mgs:temp map_settings.base.time set from storage mgs:maps $(mode)[$(idx)].time
function mgs:v5.5.0/maps/editor/settings_base with storage mgs:temp map_settings.base
function mgs:v5.5.0/multiplayer/show_dialog with storage mgs:temp

