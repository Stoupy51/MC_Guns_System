
#> mgs:v5.10.0/missions/show_setup
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/setup with storage mgs:temp _setup
#
# @args		state (string)
#			state_color (string)
#			map (string)
#			map_color (string)
#			players (unknown)
#

$data modify storage mgs:temp dialog set value {"type": "minecraft:multi_action", "title": ["", "🎯 ", {"translate": "mgs.missions_setup","fallback": "Missions Setup", "color": "aqua", "bold": true}, " 🎯"], "body": [{"type": "minecraft:plain_message", "contents": {"text": "$(state)", "color": "$(state_color)"}}], "actions": [{"label": ["", "🗺 ", {"text": "$(map)", "color": "$(map_color)"}], "tooltip": {"translate": "mgs.change_the_map","fallback": "Change the map"}, "action": {"type": "run_command", "command": "/function mgs:v5.10.0/missions/map_select"}}, {"label": ["", "⚔ ", {"translate": "mgs.classes","fallback": "Classes", "color": "aqua"}], "tooltip": {"translate": "mgs.select_your_class","fallback": "Select your class"}, "action": {"type": "run_command", "command": "/function mgs:v5.10.0/multiplayer/select_class"}}, {"label": ["", "👥 ", {"text": "Manage Players ($(players))", "color": "dark_aqua"}], "tooltip": {"translate": "mgs.add_or_remove_players_from_the_mission","fallback": "Add or remove players from the mission"}, "action": {"type": "run_command", "command": "/function mgs:v5.10.0/players/list_missions"}}, {"label": ["", "👥 ", {"translate": "mgs.all_players_join","fallback": "All Players Join", "color": "green"}], "tooltip": {"translate": "mgs.add_every_online_player_to_the_mission","fallback": "Add every online player to the mission"}, "action": {"type": "run_command", "command": "/execute as @a run function mgs:v5.10.0/players/mi_join"}}, {"label": ["", "▶ ", {"translate": "mgs.start","fallback": "START", "color": "green"}], "tooltip": {"translate": "mgs.start_the_mission","fallback": "Start the mission"}, "action": {"type": "run_command", "command": "/function mgs:v5.10.0/dialog/close_then {run:\"missions/start\"}"}}, {"label": ["", "■ ", {"translate": "mgs.stop_2","fallback": "STOP", "color": "red"}], "tooltip": {"translate": "mgs.stop_the_mission","fallback": "Stop the mission"}, "action": {"type": "run_command", "command": "/function mgs:v5.10.0/dialog/close_then {run:\"missions/stop\"}"}}, {"label": ["", "+ ", {"translate": "mgs.join","fallback": "Join", "color": "yellow"}], "tooltip": {"translate": "mgs.join_the_ongoing_mission_as_a_late_joiner","fallback": "Join the ongoing mission as a late joiner"}, "action": {"type": "run_command", "command": "/function mgs:v5.10.0/dialog/close_then {run:\"missions/join_game\"}"}}], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": ["", "◀ ", {"translate": "mgs.back","fallback": "Back", "color": "gray"}], "tooltip": {"translate": "mgs.return_to_the_configuration_menu","fallback": "Return to the configuration menu"}, "action": {"type": "minecraft:show_dialog", "dialog": "mgs:v5.10.0/config"}}}
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

