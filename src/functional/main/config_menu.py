""" The /function mgs:config dialog tree: categories, value pickers and mode setup entries. """
# Imports
from collections.abc import Callable

from stewbeet import Mem, write_function, write_versioned_function

from ...config.catalogs import TRIG_MAP_LIST_BASE
from ..helpers.dialogs import Dialogs, PickerOption
from ..helpers.text import Text


# Functions
def write_config_menu() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# /function mgs:config: every setting opens its own picker, whose buttons each run their command directly (no submit step),
	# so opening the menu never resets untouched settings. Global settings are server-wide fake-player scores.
	def power_opts(score: str, name: str) -> list[PickerOption]:
		return [
			PickerOption(label=str(i), command=f"/scoreboard players set {score} {ns}.config {i}", color="green" if i == 0 else "yellow", hover=f"Set {name} to {i}" + (" (disabled)" if i == 0 else ""))
			for i in range(6)
		]

	def config_opt(label: str, score: str, value: int, color: str, hover: str) -> PickerOption:
		return PickerOption(label=label, command=f"/scoreboard players set {score} {ns}.config {value}", color=color, hover=hover)

	Dialogs.register_value_picker("config/rpg_power", "RPG Explosion Power", "Server-wide projectile explosion power", power_opts("#projectile_explosion_power", "Projectile Explosion Power"), back_dialog="config/global")
	Dialogs.register_value_picker("config/grenade_power", "Grenade Explosion Power", "Server-wide grenade explosion power", power_opts("#grenade_explosion_power", "Grenade Explosion Power"), back_dialog="config/global")
	Dialogs.register_value_picker("config/max_ammo", "Max Ammo Mode", "How the Max Ammo powerup refills weapons", [
		config_opt("OG", "#max_ammo_reload_weapons", 0, "yellow", "Only refill magazines in inventory (OG zombies)"),
		config_opt("Recent", "#max_ammo_reload_weapons", 1, "green", "Also reload current weapon (recent zombies)"),
	], back_dialog="config/global")
	Dialogs.register_value_picker("config/damage_debug", "Damage Debug", "Broadcast every hit's damage to chat", [
		config_opt("OFF", "#damage_debug", 0, "red", "Disable global damage debug"),
		config_opt("ON", "#damage_debug", 1, "green", "Enable global damage debug (tellraw @a every hit)"),
	], back_dialog="config/global")

	# Player specials: the clicking player's own scores.
	durations: dict[str, tuple[int, str]] = {"OFF": (0, "red"), "10s": (200, "yellow"), "30s": (600, "yellow"), "60s": (1200, "yellow"), "1h": (72000, "light_purple")}
	percents: dict[str, tuple[int, str]] = {"0%": (0, "red"), "20%": (20, "yellow"), "50%": (50, "yellow"), "80%": (80, "green")}

	def special_opts(special: str, values: dict[str, tuple[int, str]], hover: Callable[[str, int], str]) -> list[PickerOption]:
		return [
			PickerOption(label=label, command=f"/scoreboard players set @s {ns}.special.{special} {value}", color=color, hover=hover(label, value))
			for label, (value, color) in values.items()
		]

	Dialogs.register_value_picker("config/instant_kill", "Instant Kill", "One-shot kills for a duration (self only)", special_opts(
		"instant_kill", durations, lambda label, v: f"Set instant kill {'off' if v == 0 else f'for {label}'}"), back_dialog="config/personal")
	Dialogs.register_value_picker("config/infinite_ammo", "Infinite Ammo", "No reloads needed for a duration (self only)", special_opts(
		"infinite_ammo", durations, lambda label, v: f"Set infinite ammo {'off' if v == 0 else f'for {label}'}"), back_dialog="config/personal")
	Dialogs.register_value_picker("config/quick_reload", "Quick Reload", "Reduce reload time (self only)", special_opts(
		"quick_reload", percents, lambda label, _: f"Set quick reload to {label}"), back_dialog="config/personal")
	Dialogs.register_value_picker("config/quick_swap", "Quick Swap", "Reduce weapon-swap time (self only)", special_opts(
		"quick_swap", percents, lambda label, _: f"Set quick swap to {label}"), back_dialog="config/personal")

	# Categories by scope, each a sub-dialog returning to the top level; pickers return to their category.
	def register_category(sub_id: str, title: str, actions: list[dict[str, str]]) -> None:
		Dialogs.register_dialog(sub_id, {
			"type": "minecraft:multi_action",
			"title": Text.split_emoji(title, color="gold", bold=True),
			"actions": actions,
			# One kind of item per category, so one column.
			"columns": 1,
			"exit_action": Dialogs.dialog_back_action("config", tooltip="Return to configuration"),
		})

	register_category("config/global", "⚙ Global Settings", [
		Dialogs.dialog_show_btn(f"{ns}:config/rpg_power", "RPG Explosion Power", "Server-wide projectile explosion power", "red"),
		Dialogs.dialog_show_btn(f"{ns}:config/grenade_power", "Grenade Explosion Power", "Server-wide grenade explosion power", "gold"),
		Dialogs.dialog_show_btn(f"{ns}:config/max_ammo", "Max Ammo Mode", "How the Max Ammo powerup refills weapons", "aqua"),
		Dialogs.dialog_show_btn(f"{ns}:config/damage_debug", "Damage Debug", "Broadcast every hit's damage to chat", "yellow"),
		Dialogs.dialog_run_btn("🏠 Set Lobby Here", f"/function {ns}:v{version}/lobby/set", "Players return here, with this rotation and dimension, when their game ends", "green"),
		Dialogs.dialog_run_btn("🏠 Clear Lobby", f"/function {ns}:v{version}/lobby/clear", "Players stay where their game ends", "red"),
		Dialogs.dialog_run_btn("🌐 Enable Public Lobby", f"/function {ns}:v{version}/lobby/public/enable", "Players join a mode from the lobby, vote for its game and map, and play with no operator", "green"),
		Dialogs.dialog_run_btn("🌐 Disable Public Lobby", f"/function {ns}:v{version}/lobby/public/disable", "Games are started by operators again; queues and votes are cleared", "red"),
		Dialogs.dialog_run_btn("📋 Place Controls Display", f"/function {ns}:v{version}/lobby/controls/place", "A text display of the controls, with each reader's own keys, where you stand", "aqua"),
	])
	register_category("config/personal", "⚡ Personal Cheats", [
		Dialogs.dialog_show_btn(f"{ns}:config/instant_kill", "Instant Kill", "One-shot kills for a duration (self only)", "red"),
		Dialogs.dialog_show_btn(f"{ns}:config/infinite_ammo", "Infinite Ammo", "No reloads needed for a duration (self only)", "gold"),
		Dialogs.dialog_show_btn(f"{ns}:config/quick_reload", "Quick Reload", "Reduce reload time (self only)", "green"),
		Dialogs.dialog_show_btn(f"{ns}:config/quick_swap", "Quick Swap", "Reduce weapon-swap time (self only)", "aqua"),
	])
	# The three mode setups sit on the first page (one click), and team assignment lives in each mode's setup ("Manage Players"), where it makes sense.
	config_actions = [
		# Row 1: the game modes (columns=3 below).
		Dialogs.dialog_show_btn(f"{ns}:multiplayer/setup", "⚔ Multiplayer", "Open the multiplayer game setup menu", "red"),
		Dialogs.dialog_show_btn(f"{ns}:zombies/setup", "🧟 Zombies", "Open the zombies setup menu", "green"),
		Dialogs.dialog_show_btn(f"{ns}:missions/setup", "🎯 Missions", "Open the mission setup menu", "gold"),
		# Row 2: settings and tools.
		Dialogs.dialog_show_btn(f"{ns}:config/global", "⚙ Global Settings", "Server-wide gameplay settings", "gold"),
		Dialogs.dialog_show_btn(f"{ns}:config/personal", "⚡ Personal Cheats", "Self-only powerups", "light_purple"),
		Dialogs.dialog_run_btn("🗺 Map Editor", f"/trigger {ns}.player.config set {TRIG_MAP_LIST_BASE}", "Create, edit and manage the maps", "yellow"),
		Dialogs.dialog_run_btn("📊 Reset Player Stats", f"/function {ns}:v{version}/stats/admin/players {{page:0}}", "Pick a player to reset completely: stats, levels, leaderboard entries and advancements", "red"),
		Dialogs.dialog_run_btn("🏆 Reset Leaderboard", f"/function {ns}:v{version}/stats/admin/boards", "Empty one Zombies or Missions map's leaderboard", "red"),
	]
	Dialogs.register_dialog("config", {
		"type": "minecraft:multi_action",
		"title": Text.split_emoji("☣ MGS Configuration ☣", color="gold", bold=True),
		"body": [{"type": "minecraft:plain_message", "width": 300, "contents": {"text": "Pick a game mode, or a settings category", "color": "gray"}}],
		"actions": config_actions,
		"columns": 3,
		"exit_action": Dialogs.close_action({"translate": "gui.done"}),
	})

	# Only operators can run it, so the tag tells the Player Settings menu who gets a Configuration button.
	write_function(f"{ns}:config", f"""
tag @s add {ns}.config_access
dialog show @s {Dialogs.dialog_ref('config')}
""")

	write_versioned_function("dialog/close_then", f"""
dialog clear @s
$function {ns}:v{version}/$(run)
""")

