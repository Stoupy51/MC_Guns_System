""" Starting a game: teams, bounds, spawn markers and the gamemode setup hook. """
# Imports
from stewbeet import Mem, write_versioned_function

from ...helpers import MGS_TAG
from ...helpers.lifecycle import GameLifecycle
from ..gamemodes.dispatch import gm_dispatch

# Constants
OBJECTIVES: dict[str, tuple[str, str]] = {
	"dom": ("domination", "Domination points"), "hp": ("hardpoint", "Hardpoint zones"),
	"snd": ("search_and_destroy", "bomb sites"), "demo": ("search_and_destroy", "bomb sites"),
}
""" What a mode is played over: its list in the map data, and its name in the message of a map without any. """


# Functions
def write_multiplayer_start() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	objective_guards: str = "\n".join(
		f'execute if data storage {ns}:multiplayer game{{gamemode:"{mode}"}} unless data storage {ns}:multiplayer game.map.{field}[0] '
		f'run return run tellraw @s [{MGS_TAG},{{"text":"This map has no {name}! Pick another map or gamemode.","color":"red"}}]'
		for mode, (field, name) in OBJECTIVES.items()
	)

	## A map must be loaded first.
	write_versioned_function("multiplayer/start", f"""
{GameLifecycle.game_start_guards(ns, "multiplayer", "Game")}

# Players join a side through Manage Players or + Join.
execute unless entity @a[scores={{{ns}.mp.in_game=1}}] run return run tellraw @s [{MGS_TAG},{{"text":"No players have joined a team. Use Manage Players first.","color":"red"}}]

{GameLifecycle.mode_start_map_bootstrap_lines(ns, "multiplayer", normalize_legacy=True, map_guards=objective_guards)}

scoreboard players set #red {ns}.mp.team 0
scoreboard players set #blue {ns}.mp.team 0
scoreboard players set #mp_has_boundary {ns}.data 0
scoreboard players set @a {ns}.mp.kills 0
scoreboard players set @a {ns}.mp.deaths 0
scoreboard players set @a[scores={{{ns}.mp.in_game=1}}] {ns}.mp.death_count 0
scoreboard players reset @a {ns}.mp.killed_by

scoreboard players add #mp_match {ns}.data 1
scoreboard players operation @a[scores={{{ns}.mp.in_game=1}}] {ns}.mp.match = #mp_match {ns}.data

# Per-match XP for the after-action line; lifetime totals stay, and so does the count of a mission under way.
scoreboard players set @a[scores={{{ns}.mp.in_game=1}}] {ns}.mp.xp_session 0

# Cleared here and re-claimed by the gamemode's setup, so S&D or Demolition never inherit a stale claim.
execute store result score #mp_timer {ns}.data run data get storage {ns}:multiplayer game.time_limit
scoreboard players set #mp_mode_owns_timer {ns}.data 0

# FFA joins everyone; otherwise each player's chosen side, auto-assigning those who opted in without one.
execute if data storage {ns}:multiplayer game{{gamemode:"ffa"}} run team join {ns}.ffa @a[scores={{{ns}.mp.in_game=1}}]
execute unless data storage {ns}:multiplayer game{{gamemode:"ffa"}} as @a[scores={{{ns}.mp.in_game=1}}] if score @s {ns}.mp.team matches 1 run team join {ns}.red @s
execute unless data storage {ns}:multiplayer game{{gamemode:"ffa"}} as @a[scores={{{ns}.mp.in_game=1}}] if score @s {ns}.mp.team matches 2 run team join {ns}.blue @s
execute unless data storage {ns}:multiplayer game{{gamemode:"ffa"}} as @a[scores={{{ns}.mp.in_game=1}},sort=random] unless score @s {ns}.mp.team matches 1.. run function {ns}:v{version}/multiplayer/auto_assign_team

tag @a[scores={{{ns}.mp.in_game=1}}] add {ns}.give_class_menu

execute as @a[scores={{{ns}.mp.in_game=1}}] run gamemode spectator @s
execute as @a[scores={{{ns}.mp.in_game=1}}] run function {ns}:v{version}/multiplayer/gamemodes/zones/receive_waypoints

scoreboard players set @a[scores={{{ns}.mp.in_game=1}}] {ns}.mp.spectate_timer 0

{GameLifecycle.regen_enable_lines(ns, f"@a[scores={{{ns}.mp.in_game=1}}]")}

function {ns}:v{version}/shared/load_base_coordinates {{mode:"multiplayer"}}

# Needs 2 points.
execute if data storage {ns}:multiplayer game.map.boundaries[0] if data storage {ns}:multiplayer game.map.boundaries[1] run scoreboard players set #mp_has_boundary {ns}.data 1

execute if score #mp_has_boundary {ns}.data matches 1 run function {ns}:v{version}/shared/load_bounds {{mode:"multiplayer"}}

# A spawn or an objective summoned in an unloaded chunk would not be found, and would stay there after the match.
execute if score #mp_has_boundary {ns}.data matches 1 run function {ns}:v{version}/shared/keep_bounds {{mode:"multiplayer"}}

{GameLifecycle.preload_view_lines(ns, "mp")}

# External datapacks can register maps and classes.
function #{ns}:multiplayer/register_maps
function #{ns}:multiplayer/register_classes

{GameLifecycle.schedule_preload_complete_line(ns, "multiplayer")}

tellraw @a[scores={{{ns}.mp.in_game=1..}}] ["","⚔ ",{{"text":"Loading the map...","color":"yellow"}}]
""")

	write_versioned_function("multiplayer/preload_complete", f"""
execute unless data storage {ns}:multiplayer game{{state:"preparing"}} run return fail
{GameLifecycle.wait_for_map_lines(ns, "multiplayer")}

execute as @a[scores={{{ns}.mp.in_game=1}}] run gamemode adventure @s

function {ns}:v{version}/shared/summon_oob {{mode:"multiplayer"}}

function {ns}:v{version}/multiplayer/summon_spawns

function #{ns}:multiplayer/on_game_start

scoreboard objectives add {ns}.sidebar dummy
{gm_dispatch(ns, version, "setup")}
function {ns}:v{version}/multiplayer/gamemodes/zones/turn

# After the entity and setup summons.
execute if data storage {ns}:multiplayer game.map.start_commands[0] run function {ns}:v{version}/shared/run_start_commands {{mode:"multiplayer"}}

# Score limit and initial timer values for the sidebar.
execute store result score #score_limit {ns}.data run data get storage {ns}:multiplayer game.score_limit
execute store result score #timer_sec {ns}.data run scoreboard players get #mp_timer {ns}.data
scoreboard players operation #timer_sec {ns}.data /= #20 {ns}.data
execute store result score #timer_min {ns}.data run scoreboard players get #timer_sec {ns}.data
scoreboard players operation #timer_min {ns}.data /= #60 {ns}.data
scoreboard players operation #timer_mod {ns}.data = #timer_sec {ns}.data
scoreboard players operation #timer_mod {ns}.data %= #60 {ns}.data
scoreboard players operation #timer_tens {ns}.data = #timer_mod {ns}.data
scoreboard players operation #timer_tens {ns}.data /= #10 {ns}.data
scoreboard players operation #timer_ones {ns}.data = #timer_mod {ns}.data
scoreboard players operation #timer_ones {ns}.data %= #10 {ns}.data

{gm_dispatch(ns, version, "sidebar")}

# Kills in the tab list.
scoreboard objectives setdisplay list {ns}.mp.kills

function {ns}:v{version}/multiplayer/tp_all_to_spawns

execute as @a[scores={{{ns}.mp.in_game=1}}] at @s run function {ns}:v{version}/multiplayer/apply_class

# For change detection during prep.
execute as @a[scores={{{ns}.mp.in_game=1}}] run scoreboard players operation @s {ns}.mp.prev_class = @s {ns}.mp.class
""")

	## Last step of preload_complete, which a hosted match puts off (see lobby/host.py).
	write_versioned_function("multiplayer/prep_freeze", GameLifecycle.prep_freeze_lines(ns, "mp"))
	write_versioned_function("multiplayer/begin_prep", f"""
function {ns}:v{version}/multiplayer/prep_freeze

# Everyone, so classes can change during prep.
execute as @a[scores={{{ns}.mp.in_game=1}}] run function {ns}:v{version}/multiplayer/select_class

# Prep lasts 10 s.
schedule function {ns}:v{version}/multiplayer/end_prep 200t
scoreboard players set #mp_prep {ns}.data 10
function {ns}:v{version}/multiplayer/countdown

tellraw @a[scores={{{ns}.mp.in_game=1..}}] ["","⚔ ",[{{"text":"","color":"gold","bold":true}},{{"text":"Preparing"}},"! "],{{"text":"Choose your class! Game starts in 10 seconds!","color":"yellow"}}]
""")

