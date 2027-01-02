
#> mgs:v5.10.0/maps/editor/map/page
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/on_selected with storage mgs:temp map_menu
#			mgs:v5.10.0/maps/editor/map/settings_write with storage mgs:temp map_menu
#			mgs:v5.10.0/maps/editor/map/delete with storage mgs:temp map_menu
#			mgs:v5.10.0/maps/editor/map/enter with storage mgs:temp map_menu
#
# @args		mode (unknown)
#			idx (unknown)
#			list (unknown)
#

$execute unless data storage mgs:maps $(mode)[$(idx)] run return run function mgs:v5.10.0/maps/editor/list/$(mode)

data modify storage mgs:temp dialog set value {"type": "minecraft:multi_action", "title": [{"text": "🗺 "}, {"text": "", "color": "gold", "bold": true}], "body": [{"type": "minecraft:plain_message", "width": 300, "contents": [{"text": ""}, {"text": "\nId: ", "color": "gray"}, {"text": "", "color": "aqua"}, [{"text":"\n", "color": "gray"}, {"translate": "mgs.dimension","fallback": "Dimension: "}], {"text": "", "color": "aqua"}]}], "actions": [{"label": ["", "📝 ", {"translate": "mgs.edit","fallback": "Edit", "color": "yellow"}], "tooltip": {"translate": "mgs.place_its_elements_or_join_whoever_is_doing_it","fallback": "Place its elements, or join whoever is doing it"}, "action": {"type": "run_command", "command": "/function mgs:v5.10.0/maps/editor/on_selected {run:\"enter\"}"}}, {"label": ["", "⚙ ", {"translate": "mgs.settings","fallback": "Settings", "color": "aqua"}], "tooltip": {"translate": "mgs.name_description_dimension_time_of_day_and_base","fallback": "Name, description, dimension, time of day and base"}, "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1731"}}, {"label": ["", "📄 ", {"translate": "mgs.duplicate","fallback": "Duplicate", "color": "green"}], "tooltip": {"translate": "mgs.copy_this_map_under_a_new_id","fallback": "Copy this map under a new id"}, "action": {"type": "run_command", "command": "/function mgs:v5.10.0/maps/editor/on_selected {run:\"duplicate\"}"}}, {"label": ["", "📋 ", {"translate": "mgs.export","fallback": "Export", "color": "light_purple"}], "tooltip": {"translate": "mgs.show_this_maps_data_ready_to_copy","fallback": "Show this map's data, ready to copy"}, "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1732"}}, {"label": ["", "🗑 ", {"translate": "mgs.delete","fallback": "Delete", "color": "red"}], "tooltip": {"translate": "mgs.asks_you_first","fallback": "Asks you first"}, "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1733"}}], "columns": 1, "pause": false, "after_action": "none", "exit_action": {"label": ["", "◀ ", {"translate": "mgs.back","fallback": "Back", "color": "gray"}], "tooltip": {"translate": "mgs.back_to_the_map_list","fallback": "Back to the map list"}, "action": {"type": "run_command", "command": ""}}}
$data modify storage mgs:temp dialog.title[1].text set from storage mgs:maps $(mode)[$(idx)].name
$data modify storage mgs:temp dialog.body[0].contents[0].text set from storage mgs:maps $(mode)[$(idx)].description
$data modify storage mgs:temp dialog.body[0].contents[2].text set from storage mgs:maps $(mode)[$(idx)].id
data modify storage mgs:temp dialog.body[0].contents[4].text set value "minecraft:overworld"
$data modify storage mgs:temp dialog.body[0].contents[4].text set from storage mgs:maps $(mode)[$(idx)].dimension
$data modify storage mgs:temp dialog.exit_action.action.command set value "/trigger mgs.player.config set $(list)"
function mgs:v5.10.0/maps/editor/show_menu

