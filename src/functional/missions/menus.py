""" Missions setup and map selection dialogs. """

# Imports
import json

from stewbeet import Mem, write_versioned_function

from ..core.setup_menus import write_setup_menu
from ..helpers.dialogs import Dialogs


# Functions
def generate_missions_menus() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	setup_actions = [
		Dialogs.dialog_run_btn("🗺 $(map)", f"/function {ns}:v{version}/missions/map_select", "Change the map", "$(map_color)"),
		Dialogs.dialog_run_btn("⚔ Classes", f"/function {ns}:v{version}/multiplayer/select_class", "Select your class", "aqua"),
		Dialogs.dialog_run_btn("👥 Manage Players ($(players))", f"/function {ns}:v{version}/players/list_missions", "Add or remove players from the mission", "dark_aqua"),
		# The missions equivalent of multiplayer's "Auto Team".
		Dialogs.dialog_run_btn("👥 All Players Join", f"/execute as @a run function {ns}:v{version}/players/mi_join", "Add every online player to the mission", "green"),
		Dialogs.dialog_final_btn("▶ START", "missions/start", "Start the mission", "green"),
		Dialogs.dialog_final_btn("■ STOP", "missions/stop", "Stop the mission", "red"),
		Dialogs.dialog_final_btn("+ Join", "missions/join_game", "Join the ongoing mission as a late joiner", "yellow"),
	]
	write_setup_menu(
		"missions", ["🎯 ", {"text": "Missions Setup", "color": "aqua", "bold": True}, " 🎯"],
		prepare=f"execute store result storage {ns}:temp _setup.players int 1 if entity @a[scores={{{ns}.mi.in_game=1}}]",
		actions=setup_actions,
	)

	back: str = json.dumps(Dialogs.open_action("missions/setup"))
	write_versioned_function("missions/map_select", f"""
data modify storage {ns}:temp dialog set value {{type:"minecraft:multi_action",title:["","🗺 ",{{text:"Select Mission Map",color:"aqua",bold:true}}],body:[{{type:"minecraft:plain_message",contents:{{text:"Click a map to select it",color:"gray"}}}}],actions:[],columns:1,pause:false,after_action:"none",exit_action:{{label:["","◀ ",{{text:"Back",color:"gray"}}],tooltip:{{text:"Return to setup"}},action:{back}}}}}

data modify storage {ns}:temp _map_iter set from storage {ns}:maps missions
scoreboard players set #map_idx {ns}.data 0
data modify storage {ns}:temp _map_select_mode set value "missions"
execute if data storage {ns}:temp _map_iter[0] run function {ns}:v{version}/shared/maps/select_iter

# multi_action needs at least one action.
execute unless data storage {ns}:temp dialog.actions[0] run data modify storage {ns}:temp dialog.actions append value {{label:{{text:"No mission maps",color:"red"}},tooltip:{{text:"Create one in the map editor first"}},action:{back}}}

function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")

