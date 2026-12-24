""" The warmup phase and the shooting block that holds during it. """
# Imports
from stewbeet import Mem, write_versioned_function

from ...helpers.lifecycle import GameLifecycle
from ..gamemodes.dispatch import GAMEMODE_NAMES


# Functions
def write_multiplayer_prep() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# No shooting during prep.
	write_versioned_function("player/right_click", f"""
execute if score @s {ns}.mp.in_game matches 1 if data storage {ns}:multiplayer game{{state:"preparing"}} run return run scoreboard players set @s {ns}.pending_clicks 0
""", prepend=True)

	## The name of the selected gamemode, in `<ns>:temp gamemode_name`.
	write_versioned_function("multiplayer/read_gamemode_name", "\n".join((
		f'data modify storage {ns}:temp gamemode_name set value "No gamemode"',
		*(
			f'execute if data storage {ns}:multiplayer game{{gamemode:"{gamemode}"}} run data modify storage {ns}:temp gamemode_name set value "{name}"'
			for gamemode, name in GAMEMODE_NAMES.items()
		),
	)))
	GameLifecycle.write_countdown(
		"multiplayer", "mp", goal=f'{{"storage":"{ns}:temp","nbt":"gamemode_name","interpret":true}}',
		prepare=f"function {ns}:v{version}/multiplayer/read_gamemode_name",
	)

	# During the 10 s warmup, class changes apply at once.
	write_versioned_function("multiplayer/prep_tick", f"""
execute as @a[scores={{{ns}.mp.in_game=1}}] unless score @s {ns}.mp.class = @s {ns}.mp.prev_class at @s run function {ns}:v{version}/multiplayer/apply_class
execute as @a[scores={{{ns}.mp.in_game=1}}] run scoreboard players operation @s {ns}.mp.prev_class = @s {ns}.mp.class
""")

	write_versioned_function("multiplayer/end_prep", f"""
{GameLifecycle.end_prep_transition_lines(ns, "multiplayer", "mp")}

# The state is now active and chunks had time to load.
function {ns}:v{version}/shared/maps/call_script_at_base {{mode:"multiplayer",script:"start"}}

tellraw @a[scores={{{ns}.mp.in_game=1..}}] ["","⚔ ",[{{"text":"","color":"green","bold":true}},{{"text":"GO! GO! GO!"}}]]

execute as @a[scores={{{ns}.mp.in_game=1}}] at @s run function {ns}:v{version}/multiplayer/preload_skin
schedule function {ns}:v{version}/multiplayer/clear_skin_preload 100t
""")

