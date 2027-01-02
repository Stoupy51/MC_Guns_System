
#> mgs:v5.10.0/maps/editor/map/delete_confirm
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/on_selected with storage mgs:temp map_menu
#
# @args		mode (unknown)
#			idx (unknown)
#

data modify storage mgs:temp dialog set value {"type": "minecraft:confirmation", "title": {"translate": "mgs.delete_map","fallback": "Delete Map", "color": "red", "bold": true}, "body": [{"type": "minecraft:plain_message", "contents": [{"translate": "mgs.delete_2","fallback": "Delete "}, {"text": "", "color": "gold"}, [{"text":"?\n"}, {"translate": "mgs.this_cannot_be_undone","fallback": "This cannot be undone."}]]}], "pause": false, "after_action": "none", "yes": {"label": {"translate": "mgs.delete","fallback": "Delete", "color": "red"}, "action": {"type": "run_command", "command": "/function mgs:v5.10.0/maps/editor/on_selected {run:\"delete\"}"}}, "no": {"label": {"translate": "mgs.cancel","fallback": "Cancel", "color": "gray"}, "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1730"}}}
$data modify storage mgs:temp dialog.body[0].contents[1].text set from storage mgs:maps $(mode)[$(idx)].name
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

