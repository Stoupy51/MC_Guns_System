""" Command blocks every mode's start, prep and late-join flows are assembled from. """
# Imports
from stewbeet import McFunction, Mem, write_versioned_function

from . import MGS_TAG
from .text import Text
from .titles import TitleTimes


# Classes
class GameLifecycle:
	""" Command blocks every mode's start, prep and late-join flows are assembled from. """

	# Functions
	@staticmethod
	def game_active_guard(ns: str, storage: str) -> str:
		""" Return the standard guard command for active games. """
		return f'execute unless data storage {ns}:{storage} game{{state:"active"}} run return fail'

	@staticmethod
	def game_start_guards(ns: str, storage: str, mode_name: str) -> str:
		""" Return the guard for game start functions, one line per state but the lobby. """
		return f"""
execute if data storage {ns}:{storage} game{{state:"active"}} run return run tellraw @s [{MGS_TAG},{{"text":"{mode_name} already in progress!","color":"red"}}]
execute if data storage {ns}:{storage} game{{state:"preparing"}} run return run tellraw @s [{MGS_TAG},{{"text":"{mode_name} already preparing!","color":"red"}}]
execute if data storage {ns}:{storage} game{{state:"ended"}} run return run tellraw @s [{MGS_TAG},{{"text":"{mode_name} still on its end screen, press STOP to skip it!","color":"red"}}]
""".strip()

	@staticmethod
	def game_stop_guard(ns: str, storage: str) -> str:
		""" Return the guard for game stop functions: in the lobby there is nothing to end, and the players waiting keep their place. """
		return f'execute if data storage {ns}:{storage} game{{state:"lobby"}} run return run tellraw @s [{MGS_TAG},{{"text":"No game to stop!","color":"red"}}]'

	@staticmethod
	def normalize_map_command_lines(ns: str, storage: str) -> str:
		""" Return the legacy respawn/start command normalization block for a map. """
		return f"""
execute unless data storage {ns}:{storage} game.map.respawn_commands if data storage {ns}:{storage} game.map.respawn_command[0] run data modify storage {ns}:{storage} game.map.respawn_commands set from storage {ns}:{storage} game.map.respawn_command
execute unless data storage {ns}:{storage} game.map.respawn_commands if data storage {ns}:{storage} game.map.respawn_command.command run data modify storage {ns}:{storage} game.map.respawn_commands set value []
execute unless data storage {ns}:{storage} game.map.respawn_commands[0] if data storage {ns}:{storage} game.map.respawn_command.command run data modify storage {ns}:{storage} game.map.respawn_commands append from storage {ns}:{storage} game.map.respawn_command
execute unless data storage {ns}:{storage} game.map.respawn_commands run data modify storage {ns}:{storage} game.map.respawn_commands set value []
execute unless data storage {ns}:{storage} game.map.start_commands run data modify storage {ns}:{storage} game.map.start_commands set value []
""".strip()

	@staticmethod
	def other_mode_guard_lines(ns: str, prefix: str) -> str:
		""" Return the lines refusing a player who is in another mode, run as that player.

		Args:
			prefix: The joined mode's score prefix ("mp", "mi" or "zb").
		"""
		return "\n".join(
			f'execute if score @s {ns}.{other}.in_game matches 1 run return run tellraw @s [{MGS_TAG},{{"text":"Leave your current game first!","color":"red"}}]'
			for other in ("mp", "mi", "zb") if other != prefix
		)

	@staticmethod
	def preload_view_lines(ns: str, score_prefix: str) -> str:
		""" Return the lines sending a mode's players, spectators by then, to the base of its map while the chunks load. """
		return f"""
execute store result storage {ns}:temp _tp.x int 1 run scoreboard players get #gm_base_x {ns}.data
execute store result storage {ns}:temp _tp.y int 1 run scoreboard players get #gm_base_y {ns}.data
execute store result storage {ns}:temp _tp.z int 1 run scoreboard players get #gm_base_z {ns}.data
execute as @a[scores={{{ns}.{score_prefix}.in_game=1}}] run function {ns}:v{Mem.ctx.project_version}/shared/tp_to_position with storage {ns}:temp _tp
""".strip()

	@staticmethod
	def schedule_preload_complete_line(ns: str, mode: str) -> str:
		""" Return the preload-complete schedule command for a mode. """
		version: str = Mem.ctx.project_version
		return f'schedule function {ns}:v{version}/{mode}/preload_complete 20t'

	@staticmethod
	def wait_for_map_lines(ns: str, mode: str) -> str:
		""" Return the lines putting a mode's preload_complete off for a second while its map loads: a spawn summoned too early is not found.

		The loaded map then takes its time of day.
		"""
		return f"""
function {ns}:v{Mem.ctx.project_version}/shared/check_map_loaded {{mode:"{mode}"}}
execute if score #map_loaded {ns}.data matches 0 run return run {GameLifecycle.schedule_preload_complete_line(ns, mode)}
function {ns}:v{Mem.ctx.project_version}/shared/apply_time {{mode:"{mode}"}}
""".strip()

	@staticmethod
	def prep_freeze_lines(ns: str, score_prefix: str) -> McFunction:
		""" Return shared prep freeze/effects lines for a mode's in-game players. """
		selector: str = f'@a[scores={{{ns}.{score_prefix}.in_game=1}}]'
		return f"""
effect give {selector} darkness 25 255 true
effect give {selector} blindness 25 255 true
effect give {selector} night_vision 25 255 true
execute as {selector} run attribute @s minecraft:movement_speed base set 0
execute as {selector} run attribute @s minecraft:jump_strength base set 0
"""

	@staticmethod
	def write_countdown(mode: str, score_prefix: str, goal: str, prepare: str = "") -> None:
		""" Write `<mode>/countdown`, which shows the seconds left before a game starts under the name of its map, from `#<prefix>_prep` down.

		Args:
			goal:    Component in front of the seconds.
			prepare: Commands `goal` needs.
		"""
		ns: str = Mem.ctx.project_id
		function: str = f"{ns}:v{Mem.ctx.project_version}/{mode}/countdown"
		players: str = f"@a[scores={{{ns}.{score_prefix}.in_game=1..}}]"
		seconds: str = f"#{score_prefix}_prep {ns}.data"
		write_versioned_function(f"{mode}/countdown", f"""
execute unless data storage {ns}:{mode} game{{state:"preparing"}} run return 0
execute if score {seconds} matches ..0 run return 0

{prepare}
{TitleTimes.COUNTDOWN.cmd(players)}
title {players} subtitle ["",{goal},"   ",{{"score":{{"name":"#{score_prefix}_prep","objective":"{ns}.data"}},"color":"yellow","bold":true}}]
title {players} title {{"storage":"{ns}:{mode}","nbt":"game.map.name","interpret":true,"color":"gold","bold":true}}
execute if score {seconds} matches ..3 as {players} at @s run playsound minecraft:block.note_block.hat player @s ~ ~ ~ 1 1

scoreboard players remove {seconds} 1
schedule function {function} 20t
""")

	@staticmethod
	def end_prep_transition_lines(ns: str, storage: str, score_prefix: str) -> McFunction:
		"""Return shared end-prep transition lines (guard, active state, restore, clear effects)."""
		selector: str = f'@a[scores={{{ns}.{score_prefix}.in_game=1}}]'
		return f"""
execute unless data storage {ns}:{storage} game{{state:"preparing"}} run return fail
data modify storage {ns}:{storage} game.state set value "active"
execute as {selector} run attribute @s minecraft:movement_speed base reset
execute as {selector} run attribute @s minecraft:jump_strength base reset
effect clear {selector} darkness
effect clear {selector} blindness
effect clear {selector} night_vision
"""

	@staticmethod
	def login_lines(ns: str, storage: str, score_prefix: str) -> str:
		""" Return the lines sorting out a mode's player who logs back in: out of a game that ended without them, or free of the preparation they left in.

		The class menu tag tells a player of the ended game from one who only waits in the lobby for the next.
		"""
		in_game: str = f"{ns}.{score_prefix}.in_game"
		playing: str = f'execute if score @s {in_game} matches 1 if data storage {ns}:{storage} game{{state:"active"}}'
		return f"""
execute if entity @s[tag={ns}.give_class_menu,scores={{{in_game}=1}}] if data storage {ns}:{storage} game{{state:"lobby"}} run function {ns}:v{Mem.ctx.project_version}/{storage}/reset_player
{playing} run attribute @s minecraft:movement_speed base reset
{playing} run attribute @s minecraft:jump_strength base reset
{playing} run effect clear @s darkness
{playing} run effect clear @s blindness
{playing} run effect clear @s night_vision
""".strip()

	@staticmethod
	def late_join_flow_lines(
		ns: str,
		storage: str,
		in_game_objective: str,
		no_active_text: str,
		already_in_text: str,
		init_lines: str,
		respawn_function: str,
		announce_text: str,
		announce_color: str,
		*,
		setup_extra_lines: str = "",
		post_class_lines: str = "",
		class_menu_lines: str = "",
		xp_side: str = "mp",
	) -> str:
		""" Return a mode late-join flow with hook points for mode-specific setup.

		class_menu_lines: replaces the default multiplayer class/loadout selection block.
		Modes without loadouts (zombies gives a fixed knife + starting pistol) pass their own giving logic here so a late-joiner isn't prompted to pick a multiplayer class. """
		version: str = Mem.ctx.project_version
		guard_line: str = (
			f'execute unless data storage {ns}:{storage} game{{state:"active"}} unless data storage {ns}:{storage} game{{state:"preparing"}} '
			f'run return run tellraw @s [{MGS_TAG},{{"text":"{no_active_text}","color":"red"}}]'
		)
		double_join_guard: str = (
			f'execute if score @s {in_game_objective} matches 1 '
			f'run return run tellraw @s [{MGS_TAG},{{"text":"{already_in_text}","color":"red"}}]'
		)

		parts: list[str] = [
			f'# Require an active game\n{guard_line}',
			f'# Prevent double-joining\n{double_join_guard}',
			GameLifecycle.other_mode_guard_lines(ns, in_game_objective.split(".")[1]),
			f'# Tag as in-game and reset stats\n{init_lines.strip()}',
			'# Setup player\ngamemode adventure @s',
		]
		if setup_extra_lines.strip():
			parts.append(setup_extra_lines.strip())
		parts.append(f'# Reset stamina so the stamina system re-inits this player at full (it owns the hunger bar)\nscoreboard players set @s {ns}.stam_seen 0')
		if class_menu_lines.strip():
			# Mode-specific loadout (zombies gives a fixed knife and pistol, no class prompt).
			parts.append(class_menu_lines.strip())
		else:
			# The class before its menu, which marks the one given.
			parts.append(f'tag @s add {ns}.give_class_menu\nfunction {ns}:v{version}/multiplayer/apply_class\nfunction {ns}:v{version}/multiplayer/select_class')
		if post_class_lines.strip():
			parts.append(post_class_lines.strip())
		parts.extend([
			f'# Teleport to spawn\nfunction {respawn_function}',
			f'# Call map join script (executed as the joining player)\nfunction {ns}:v{version}/shared/maps/call_script_at_base {{mode:"{storage}",script:"join"}}',
			f'# Announce\ntellraw @a[scores={{{in_game_objective}=1..}}] ["",{Text.player(ns, "@s", side=xp_side, color=announce_color)},{{"text":" {announce_text}","color":"{announce_color}"}}]',
		])
		return "\n\n".join(parts)

	@staticmethod
	def mode_start_map_bootstrap_lines(ns: str, mode: str, *, normalize_legacy: bool, map_guards: str = "") -> str:
		""" Return the shared start bootstrap: selection check, load, copy, and preparing state.

		Args:
			map_guards: Lines refusing to start on the map just loaded in `game.map`.
		"""
		parts: list[str] = []
		parts.append(f"""
execute if data storage {ns}:{mode} game{{map_id:""}} run return run tellraw @s [{MGS_TAG},{{"text":"No map selected! Use the setup menu to select a map.","color":"red"}}]

function {ns}:v{Mem.ctx.project_version}/{mode}/load_map_from_storage with storage {ns}:{mode} game
execute unless score #map_load_found {ns}.data matches 1 run return run tellraw @s [{MGS_TAG},{{"text":"Map not found! Select a valid map.","color":"red"}}]

data modify storage {ns}:{mode} game.map set from storage {ns}:temp map_load.result
data remove storage {ns}:temp map_load
function {ns}:v{Mem.ctx.project_version}/shared/maps/being_edited {{map:"{ns}:{mode} game.map"}}
execute if score #being_edited {ns}.data matches 1 run return run tellraw @s [{MGS_TAG},{{"selector":"@a[tag={ns}.map_editor]","color":"white"}},{{"text":" is editing this map: pick another one, or wait until they leave the editor.","color":"red"}}]
# Editors who all disconnected would come back editing under the game.
execute if score #same_place {ns}.data matches 1 run function {ns}:v{Mem.ctx.project_version}/maps/editor/next_session
""".strip())
		if map_guards:
			parts.append(map_guards)
		if normalize_legacy:
			parts.append(GameLifecycle.normalize_map_command_lines(ns, mode))
		parts.append(f'# Set state to preparing\ndata modify storage {ns}:{mode} game.state set value "preparing"')
		return "\n\n".join(parts)

	@staticmethod
	def regen_enable_lines(ns: str, players: str) -> str:
		""" Lines to add at game start, before any game rule: disable natural regen, activate custom regen system, and skip the death screen.

		Args:
			players: Selector of the starting mode's players, so the players of a game already running keep their state.
		"""
		return f"""
execute unless score #any_game_active {ns}.data matches 1 run function {ns}:v{Mem.ctx.project_version}/shared/world_rules/save
gamerule natural_health_regeneration false
gamerule immediate_respawn true
gamerule keep_inventory true
scoreboard players set #any_game_active {ns}.data 1

# hp_prev comes from the `health` criterion; a player whose score is unset syncs on their first health change.
scoreboard players set {players} {ns}.last_hit 0
scoreboard players set {players} {ns}.hp_prev 0
execute as {players} run scoreboard players operation @s {ns}.hp_prev = @s {ns}.health

# Late joiners re-init at full stamina on their next tick.
scoreboard players set {players} {ns}.stam_seen 0

# Post effects live in player NBT, so a round that ended badly could still apply them.
execute as {players} run function {ns}:v{Mem.ctx.project_version}/player/fx_reset
""".strip()

	@staticmethod
	def regen_disable_lines(ns: str, players: str) -> str:
		""" Lines to add at game stop, once the mode's match is over: the rules of the world come back when no mode is left running.

		A multiplayer match held on its stats is "ended" until its release, and counts as over.

		Args:
			players: Selector of the stopping mode's players, read before their in_game score is cleared.
		"""
		return f"""
scoreboard players set #any_game_active {ns}.data 0
execute if data storage {ns}:multiplayer game.state unless data storage {ns}:multiplayer game{{state:"lobby"}} unless data storage {ns}:multiplayer game{{state:"ended"}} run scoreboard players set #any_game_active {ns}.data 1
execute if data storage {ns}:missions game.state unless data storage {ns}:missions game{{state:"lobby"}} run scoreboard players set #any_game_active {ns}.data 1
execute if data storage {ns}:zombies game.state unless data storage {ns}:zombies game{{state:"lobby"}} run scoreboard players set #any_game_active {ns}.data 1
execute if score #any_game_active {ns}.data matches 0 run function {ns}:v{Mem.ctx.project_version}/shared/world_rules/restore

# Stop any hunger drain and refill the bar, so nobody is left winded.
effect clear {players} minecraft:hunger
effect give {players} minecraft:saturation 5 20 true
scoreboard players set {players} {ns}.stam_out 0
scoreboard players set {players} {ns}.stam_seen 0

# Every shader id off, so nothing survives into the lobby.
execute as {players} run function {ns}:v{Mem.ctx.project_version}/player/fx_reset
""".strip()

