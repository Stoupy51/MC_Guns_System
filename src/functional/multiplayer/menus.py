""" Multiplayer setup and map selection dialogs. """

# Imports
import json

from stewbeet import Mem, write_versioned_function

from ..core.setup_menus import write_setup_menu
from ..helpers.dialogs import Dialogs, PickerOption
from .gamemodes.bomb.demo.rounds import ROUND_TICKS as DEMO_ROUND_TICKS
from .gamemodes.bomb.snd.rounds import ROUND_TICKS as SND_ROUND_TICKS, WIN_ROUNDS as SND_WIN_ROUNDS
from .gamemodes.dispatch import GAMEMODE_NAMES


# Functions
def generate_menus() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## Value pickers open from the setup dialog, and Back returns there.
	gamemode_opts = [
		PickerOption(label=name, command=f'/function {ns}:v{version}/multiplayer/choose {{field:"gamemode",value:"{gamemode}"}}', color=color, hover=f"Set gamemode to {name}")
		for (gamemode, name), color in zip(GAMEMODE_NAMES.items(), ("green", "yellow", "aqua", "light_purple", "gold", "red"), strict=True)
	]
	Dialogs.register_value_picker("multiplayer/setup/gamemode", "Gamemode", "Choose the multiplayer gamemode", gamemode_opts, back_dialog="multiplayer/setup")

	score_limit_opts = [
		PickerOption(label=str(n), command=f"/data modify storage {ns}:multiplayer game.score_limit set value {n}", color="green" if n == 50 else "yellow", hover=f"Set score limit to {n}")
		for n in [10, 20, 30, 50, 100, 200, 300, 500]
	]
	Dialogs.register_value_picker("multiplayer/setup/score_limit", "Score Limit", "Set the score needed to win", score_limit_opts, back_dialog="multiplayer/setup")

	tl_data = [("3min", 3600), ("5min", 6000), ("10min", 12000), ("15min", 18000), ("1h", 72000)]
	time_limit_opts = [
		PickerOption(label=label, command=f"/data modify storage {ns}:multiplayer game.time_limit set value {ticks}", color="green" if ticks == 12000 else "yellow", hover=f"Set time limit to {label}")
		for label, ticks in tl_data
	]
	Dialogs.register_value_picker("multiplayer/setup/time_limit", "Time Limit", "Set the match time limit", time_limit_opts, back_dialog="multiplayer/setup")

	setup_actions = [
		Dialogs.dialog_show_btn(f"{ns}:multiplayer/setup/gamemode", "🎮 $(gamemode)", "Change the gamemode", "yellow"),
		Dialogs.dialog_run_btn("🗺 $(map)", f"/function {ns}:v{version}/multiplayer/map_select", "Change the map", "$(map_color)"),
		Dialogs.dialog_show_btn(f"{ns}:multiplayer/setup/score_limit", "🏆 First to $(score_limit)", "Change the score needed to win", "yellow"),
		Dialogs.dialog_show_btn(f"{ns}:multiplayer/setup/time_limit", "⏱ $(minutes)$(unit)", "Change the match time limit", "yellow"),
		Dialogs.dialog_run_btn("Red Team ($(red))", f"/function {ns}:v{version}/players/mp_to_red", "Join Red Team", "red"),
		Dialogs.dialog_run_btn("Blue Team ($(blue))", f"/function {ns}:v{version}/players/mp_to_blue", "Join Blue Team", "blue"),
		Dialogs.dialog_run_btn("Auto Team", f"/function {ns}:v{version}/players/mp_auto", "Auto-balance across Red/Blue (in FFA, seats everyone on the single FFA team)", "yellow"),
		Dialogs.dialog_run_btn("👥 Manage Players ($(players))", f"/function {ns}:v{version}/players/list_multiplayer", "Assign players to Red/Blue teams", "dark_aqua"),
		Dialogs.dialog_run_btn("⚔ Classes", f"/function {ns}:v{version}/multiplayer/select_class", "Select your class", "aqua"),
		Dialogs.dialog_final_btn("+ Join", "multiplayer/join_game", "Join the ongoing game as a late joiner", "yellow"),
		Dialogs.dialog_final_btn("▶ START", "multiplayer/start", "Start the match", "green"),
		Dialogs.dialog_final_btn("■ STOP", "multiplayer/stop", "Stop the match", "red"),
	]
	# The bomb modes ignore both limits.
	own_rules: str = "\n".join(
		f'execute if data storage {ns}:multiplayer game{{gamemode:"{gamemode}"}} run data modify storage {ns}:temp _setup merge value '
		f'{{score_limit:"{rounds} rounds",minutes:"{ticks // 1200}:{ticks // 20 % 60:02d}",unit:" a round"}}'
		for gamemode, rounds, ticks in (("snd", SND_WIN_ROUNDS, SND_ROUND_TICKS), ("demo", 2, DEMO_ROUND_TICKS))
	)
	write_setup_menu(
		"multiplayer", ["⚔ ", {"text": "Multiplayer Setup", "color": "gold", "bold": True}, " ⚔"],
		prepare=f"""
function {ns}:v{version}/multiplayer/read_gamemode_name
data modify storage {ns}:temp _setup.gamemode set from storage {ns}:temp gamemode_name
data modify storage {ns}:temp _setup.score_limit set from storage {ns}:multiplayer game.score_limit
execute store result score #setup_minutes {ns}.data run data get storage {ns}:multiplayer game.time_limit
execute store result storage {ns}:temp _setup.minutes int 1 run scoreboard players operation #setup_minutes {ns}.data /= #1200 {ns}.data
data modify storage {ns}:temp _setup.unit set value " min"
{own_rules}
execute store result storage {ns}:temp _setup.red int 1 if entity @a[scores={{{ns}.mp.in_game=1,{ns}.mp.team=1}}]
execute store result storage {ns}:temp _setup.blue int 1 if entity @a[scores={{{ns}.mp.in_game=1,{ns}.mp.team=2}}]
execute store result storage {ns}:temp _setup.players int 1 if entity @a[scores={{{ns}.mp.in_game=1}}]
""".strip(),
		actions=setup_actions,
	)

	back: str = json.dumps(Dialogs.open_action("multiplayer/setup"))
	write_versioned_function("multiplayer/map_select", f"""
data modify storage {ns}:temp dialog set value {{type:"minecraft:multi_action",title:["","🗺 ",{{text:"Select Map",color:"aqua",bold:true}}],body:[{{type:"minecraft:plain_message",contents:{{text:"Click a map to select it",color:"gray"}}}}],actions:[],columns:1,pause:false,after_action:"none",exit_action:{{label:["","◀ ",{{text:"Back",color:"gray"}}],tooltip:{{text:"Return to setup"}},action:{back}}}}}

data modify storage {ns}:temp _map_iter set from storage {ns}:maps multiplayer
scoreboard players set #map_idx {ns}.data 0
data modify storage {ns}:temp _map_select_mode set value "multiplayer"
execute if data storage {ns}:temp _map_iter[0] run function {ns}:v{version}/shared/maps/select_iter

# multi_action needs at least one action.
execute unless data storage {ns}:temp dialog.actions[0] run data modify storage {ns}:temp dialog.actions append value {{label:{{text:"No maps registered",color:"red"}},tooltip:{{text:"Create one in the map editor first"}},action:{back}}}

function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")

