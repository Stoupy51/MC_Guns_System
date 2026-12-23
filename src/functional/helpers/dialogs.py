""" Registering a dialog and the buttons that open or run things from one. """
# Imports
import json
from dataclasses import dataclass

from stewbeet import (
	Dialog,
	Mem,
	TextComponent,
	set_json_encoder,
)
from stouputils.typing import JsonDict

from ...config.catalogs import TRIG_CLOSE, TRIG_SETUP_BASE
from .text import Text

# Constants
SETUP_MODES: tuple[str, ...] = ("multiplayer", "zombies", "missions")
""" The modes with a setup menu, in the order of its triggers. """


# Classes
@dataclass(frozen=True)
class PickerOption:
	""" One value button of a picker dialog. """
	label: str
	command: str
	""" Run as the clicking player, with its leading slash. """
	color: str
	hover: str


class Dialogs:
	""" Registering a dialog and the buttons that open or run things from one. """

	# Functions
	@staticmethod
	def btn(label: str, command: str, color: str = "yellow", hover: str = "", action: str = "suggest_command") -> str:
		""" Create a clickable button JSON component.

		Args:
			command: The command to run when the button is clicked.
			hover: Optional tooltip text to show when hovering over the button.
			action: The click event action type (default: "suggest_command").
		"""
		obj: TextComponent = [
			{"text": "[", "color": color, "click_event": {"action": action, "command": command}},
			label,
			"]",
		]
		if hover:
			obj[0]["hover_event"] = {"action": "show_text", "value": hover}
		return json.dumps(obj)

	@staticmethod
	def trigger_btn(label: str, tooltip: str, trigger: int | str) -> str:
		""" SNBT of a button sending a trigger of the player menu, for the dialogs built in functions.

		Args:
			label:   SNBT text component, like `tooltip`.
			trigger: One of the `TRIG_` values, or a macro variable holding it.
		"""
		return f'{{label:{label},tooltip:{tooltip},action:{{type:"run_command",command:"/trigger {Mem.ctx.project_id}.player.config set {trigger}"}}}}'

	@staticmethod
	def dialog_ref(dialog_id: str) -> str:
		""" Return the resource id of a registered dialog, e.g. "mgs:v5.1.0/config".

		This is what `minecraft:show_dialog` actions point at.
		"""
		return f"{Mem.ctx.project_id}:v{Mem.ctx.project_version}/{dialog_id}"

	@staticmethod
	def open_action(dialog_id: str) -> JsonDict:
		""" The action opening a menu, one that a player is never asked to confirm: a button running an operator command is.

		Args:
			dialog_id: A registered dialog, or `<mode>/setup`, whose menu is built when it opens.
		"""
		mode: str = dialog_id.removesuffix("/setup")
		if mode in SETUP_MODES:
			return {"type": "run_command", "command": f"/trigger {Mem.ctx.project_id}.player.config set {TRIG_SETUP_BASE + SETUP_MODES.index(mode)}"}
		return {"type": "minecraft:show_dialog", "dialog": Dialogs.dialog_ref(dialog_id)}

	@staticmethod
	def register_dialog(dialog_id: str, data: JsonDict) -> None:
		""" Register a dialog as a real dialog resource under `data/<ns>/dialog/v<version>/<id>.json`.

		It stays open after a click unless `data` sets another `after_action`, so the next dialog replaces it without the cursor jumping to the centre.

		Args:
			dialog_id: Path within the namespace, e.g. "config" or "multiplayer/setup".
		"""
		ns: str = Mem.ctx.project_id
		version: str = Mem.ctx.project_version
		Mem.ctx.data[ns].dialogs[f"v{version}/{dialog_id}"] = set_json_encoder(Dialog({"pause": False, "after_action": "none", **data}))

	@staticmethod
	def close_action(label: TextComponent) -> JsonDict:
		""" A footer button for a dialog that stays open after a click, which a button with no action would leave open: the server clears it. """
		return {"label": label, "action": {"type": "run_command", "command": f"/trigger {Mem.ctx.project_id}.player.config set {TRIG_CLOSE}"}}

	@staticmethod
	def close_done_snbt() -> str:
		""" The `close_action` Done button, for the dialogs built in functions. """
		return json.dumps(Dialogs.close_action({"translate": "gui.done"}))

	@staticmethod
	def dialog_final_btn(label: str, function: str, hover: str, color: str) -> JsonDict:
		""" A button running an operator function that ends the menu flow, like starting a game, and closing the dialog first.

		Args:
			function: Path after `<ns>:v<version>/`, e.g. "zombies/start".
		"""
		return Dialogs.dialog_run_btn(label, f'/function {Mem.ctx.project_id}:v{Mem.ctx.project_version}/dialog/close_then {{run:"{function}"}}', hover, color)

	@staticmethod
	def dialog_back_action(dialog_id: str, label: str = "◀ Back", tooltip: str = "Return to the previous menu") -> JsonDict:
		""" The `exit_action` entry that returns to another menu. """
		return {"label": Text.split_emoji(label, color="gray"), "tooltip": {"text": tooltip}, "action": Dialogs.open_action(dialog_id)}

	@staticmethod
	def dialog_show_btn(dialog_reference: str, label: str, hover: str, color: str | None = None) -> JsonDict:
		""" A dialog action button that opens another menu. """
		label_component: JsonDict | list[str | JsonDict] = Text.split_emoji(label, color=color) if color else Text.split_emoji(label)
		dialog_id: str = dialog_reference.split(":", 1)[-1]
		return {"label": label_component, "tooltip": {"text": hover}, "action": Dialogs.open_action(dialog_id)}

	@staticmethod
	def dialog_run_btn(label: str, command: str, hover: str, color: str = "green") -> JsonDict:
		""" A dialog action button that runs a command as the clicking player via run_command. """
		return {"label": Text.split_emoji(label, color=color), "tooltip": {"text": hover}, "action": {"type": "run_command", "command": command}}

	@staticmethod
	def register_value_picker(dialog_id: str, title: str, desc: str, options: list[PickerOption], back_dialog: str) -> None:
		""" Register a sub-dialog whose buttons each apply one value, then a Back button returns to back_dialog.

		Each value button is independent (no submit step), so opening the picker never resets untouched settings.

		Args:
			dialog_id: Path within the namespace for this picker.
			back_dialog: Path within the namespace of the dialog the Back button returns to.
		"""
		actions: list[JsonDict] = [{
			"label": {"text": o.label, "color": o.color},
			"tooltip": {"text": o.hover},
			"action": {"type": "run_command", "command": o.command},
		} for o in options]
		Dialogs.register_dialog(dialog_id, {
			"type": "minecraft:multi_action",
			"title": {"text": title, "color": "gold", "bold": True},
			"body": [{"type": "minecraft:plain_message", "width": 300, "contents": {"text": desc, "color": "gray"}}],
			"actions": actions,
			# One setting per picker, so one column.
			"columns": 1,
			"exit_action": Dialogs.dialog_back_action(back_dialog),
		})

