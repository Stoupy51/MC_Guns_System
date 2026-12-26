""" The setup menu of a mode, where each button shows the value it changes.

It is built when it opens, since the text of a dialog resolves neither a storage nor a score.
"""
# Imports
import json

from stewbeet import Mem, TextComponent, write_versioned_function
from stouputils.typing import JsonDict

from ..helpers.dialogs import Dialogs

# Constants
STATES: dict[str, tuple[str, str]] = {"lobby": ("Not started", "gray"), "preparing": ("Preparing", "yellow"), "active": ("In progress", "green"), "ended": ("End screen", "gold")}
""" Text and color of a game's state. """


# Functions
def write_setup_map() -> None:
	""" Write the function reading the name of the selected map. """
	ns: str = Mem.ctx.project_id
	write_versioned_function("shared/setup_map", f"""
$execute if data storage {ns}:maps $(mode)[{{id:"$(map_id)"}}] run data modify storage {ns}:temp _setup.map_color set value "aqua"
$data modify storage {ns}:temp _setup.map set from storage {ns}:maps $(mode)[{{id:"$(map_id)"}}].name
""")


def write_setup_menu(mode: str, title: list[TextComponent], prepare: str, actions: list[JsonDict]) -> None:
	""" Write `<mode>/setup`, run as the operator opening it, and `<mode>/choose`, which its buttons run to change the map or the rules.

	Args:
		mode:    Also the name of its storage.
		prepare: Commands setting in `<ns>:temp _setup` the macro variables of the buttons, besides $(map) and $(map_color).
	"""
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	dialog: JsonDict = {
		"type": "minecraft:multi_action",
		"title": ["", *title],
		"body": [{"type": "minecraft:plain_message", "contents": {"text": "$(state)", "color": "$(state_color)"}}],
		"actions": actions,
		"columns": 2,
		"pause": False,
		"after_action": "none",
		"exit_action": Dialogs.dialog_back_action("config", tooltip="Return to the configuration menu"),
	}
	states: str = "\n".join(
		f'execute if data storage {ns}:{mode} game{{state:"{state}"}} run data modify storage {ns}:temp _setup merge value {{state:"{text}",state_color:"{color}"}}'
		for state, (text, color) in STATES.items()
	)
	write_versioned_function(f"{mode}/setup", f"""
data modify storage {ns}:temp _setup set value {{mode:"{mode}",map:"No map selected",map_color:"red",state:"",state_color:"gray"}}
data modify storage {ns}:temp _setup.map_id set from storage {ns}:{mode} game.map_id
function {ns}:v{version}/shared/setup_map with storage {ns}:temp _setup
{states}
{prepare}
function {ns}:v{version}/{mode}/show_setup with storage {ns}:temp _setup
""")
	write_versioned_function(f"{mode}/show_setup", f"""
$data modify storage {ns}:temp dialog set value {json.dumps(dialog, ensure_ascii=False)}
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")

	Dialogs.register_dialog(f"{mode}/setup/running", {
		"type": "minecraft:confirmation",
		"title": {"text": "Game in progress", "color": "gold", "bold": True},
		"body": [{"type": "minecraft:plain_message", "width": 300, "contents": {"text": "A game keeps its mode and its map until it ends.\nStop it to change them."}}],
		"yes": Dialogs.dialog_final_btn("■ STOP", f"{mode}/stop", "Stop the game", "red"),
		"no": Dialogs.dialog_back_action(f"{mode}/setup"),
	})
	## Macro (field, value). A game reads its mode and its map from there on every tick.
	write_versioned_function(f"{mode}/choose", f"""
execute unless data storage {ns}:{mode} game{{state:"lobby"}} run return run dialog show @s {Dialogs.dialog_ref(f"{mode}/setup/running")}
$data modify storage {ns}:{mode} game.$(field) set value "$(value)"
""")

