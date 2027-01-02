
#> mgs:v5.10.0/maps/editor/list/multiplayer
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/menu
#			mgs:v5.10.0/maps/editor/on_selected
#			mgs:v5.10.0/maps/editor/map/page
#			mgs:v5.10.0/maps/editor/map/delete
#

data modify storage mgs:temp dialog set value {"type": "minecraft:multi_action", "title": ["", "🗺 ", {"translate": "mgs.map_editor","fallback": "Map Editor", "color": "gold", "bold": true}, " 🗺"], "body": [{"type": "minecraft:plain_message", "width": 300, "contents": ["", [{"text": "[", "color": "gold", "click_event": {"action": "run_command", "command": "/trigger mgs.player.config set 1710"}, "hover_event": {"action": "show_text", "value": "View Multiplayer maps"}}, "Multiplayer", "]"], "  ", [{"text": "[", "color": "gray", "click_event": {"action": "run_command", "command": "/trigger mgs.player.config set 1711"}, "hover_event": {"action": "show_text", "value": "View Zombies maps"}}, "Zombies", "]"], "  ", [{"text": "[", "color": "gray", "click_event": {"action": "run_command", "command": "/trigger mgs.player.config set 1712"}, "hover_event": {"action": "show_text", "value": "View Missions maps"}}, "Missions", "]"]]}, {"type": "minecraft:plain_message", "width": 300, "contents": {"translate": "mgs.pick_a_map_to_edit_it_or_change_its_settings","fallback": "Pick a map to edit it or change its settings", "color": "gray"}}], "actions": [], "columns": 3, "pause": false, "after_action": "none", "exit_action": {"label": ["", "◀ ", {"translate": "mgs.back","fallback": "Back", "color": "gray"}], "tooltip": {"translate": "mgs.return_to_the_configuration_menu","fallback": "Return to the configuration menu"}, "action": {"type": "minecraft:show_dialog", "dialog": "mgs:v5.10.0/config"}}}
execute unless data storage mgs:maps multiplayer[0] run data modify storage mgs:temp dialog.body[1].contents set value {"translate":"mgs.no_maps_created_yet","fallback":"No maps created yet.","color":"gray"}

data modify storage mgs:temp map_menu.maps set from storage mgs:maps multiplayer
scoreboard players set #map_page mgs.data 4000
execute if data storage mgs:temp map_menu.maps[0] run function mgs:v5.10.0/maps/editor/list_entry
data modify storage mgs:temp dialog.actions append value {"label": ["", "+ ", {"translate": "mgs.new_map","fallback": "New Map", "color": "green"}], "tooltip": {"translate": "mgs.create_a_multiplayer_map_where_you_stand","fallback": "Create a Multiplayer map where you stand"}, "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1720"}}
function mgs:v5.10.0/maps/editor/show_menu

