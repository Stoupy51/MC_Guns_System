""" Function tags through which another datapack hosts a Multiplayer match: it picks the players, the map and the gamemode, and takes them back at the end.

A hosted match ends without the 15 s on the stats, and waits for `#<ns>:multiplayer/host/begin` once its players stand on their spawns.
"""
# Imports
from stewbeet import Mem, write_tag, write_versioned_function

from .queues import PRESETS, queues


# Functions
def write_host() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	game: str = f"{ns}:multiplayer game"
	tag: str = f"{ns}:multiplayer/host"
	limits: str = "\n".join(
		f'execute if data storage {game}{{gamemode:"{preset.gamemode}"}} run '
		f"data modify storage {game} merge value {{score_limit:{preset.score_limit},time_limit:{preset.time_limit}}}"
		for preset in PRESETS
	)

	write_tag("multiplayer/on_players_placed", Mem.ctx.data[ns].function_tags, [])

	## Usage: {map_id:"hijacked",gamemode:"ffa",players:"@a[tag=playing]"}. Fails when the map cannot be played.
	write_versioned_function("multiplayer/host/start", f"""
function #{tag}/stop

$data modify storage {game} merge value {{map_id:"$(map_id)",gamemode:"$(gamemode)"}}
{limits}

scoreboard players set @a {ns}.mp.in_game 0
$scoreboard players set $(players) {ns}.mp.team 0
$scoreboard players set $(players) {ns}.mp.in_game 1

scoreboard players set #mp_hosted {ns}.data 1
# 2 while the map loads, 1 until the host begins, 0 from the countdown on
scoreboard players set #mp_host_wait {ns}.data 2
function {ns}:v{version}/multiplayer/start
execute if data storage {game}{{state:"preparing"}} run return 1

scoreboard players set #mp_hosted {ns}.data 0
scoreboard players set @a {ns}.mp.in_game 0
return fail
""", tags=[f"{tag}/start"])

	write_versioned_function("multiplayer/preload_complete", f"""
execute unless score #mp_hosted {ns}.data matches 1 run return run function {ns}:v{version}/multiplayer/begin_prep
scoreboard players set #mp_host_wait {ns}.data 1
function #{ns}:multiplayer/on_players_placed
""")

	write_versioned_function("multiplayer/host/begin", f"""
execute unless data storage {game}{{state:"preparing"}} run return fail
execute unless score #mp_host_wait {ns}.data matches 1 run return fail
scoreboard players set #mp_host_wait {ns}.data 0
function {ns}:v{version}/multiplayer/begin_prep
""", tags=[f"{tag}/begin"])

	## Hosted from here on, so that any match stops without its hold.
	write_versioned_function("multiplayer/host/stop", f"""
execute if data storage {game}{{state:"lobby"}} run return fail
scoreboard players set #mp_hosted {ns}.data 1
function {ns}:v{version}/multiplayer/stop
""", tags=[f"{tag}/stop"])

	## Run as the player, who keeps their place in the match they left by disconnecting.
	write_versioned_function("multiplayer/host/join", f"""
execute if score @s {ns}.mp.in_game matches 1 if score @s {ns}.mp.match = #mp_match {ns}.data run return run function {ns}:v{version}/multiplayer/host/join_countdown
execute if score @s {ns}.mp.in_game matches 1 run function {ns}:v{version}/multiplayer/reset_player
execute unless data storage {game}{{state:"preparing"}} unless data storage {game}{{state:"active"}} run return fail

scoreboard players set @s {ns}.mp.team 0
function {ns}:v{version}/multiplayer/join_game
function {ns}:v{version}/multiplayer/host/join_countdown
""", tags=[f"{tag}/join"])

	## Run as a player who arrives: frozen like the others until the countdown ends, with their class still to choose.
	write_versioned_function("multiplayer/host/join_countdown", f"""
execute unless data storage {game}{{state:"preparing"}} run return 1
execute unless score #mp_host_wait {ns}.data matches 0 run return 1
function {ns}:v{version}/multiplayer/prep_freeze
function {ns}:v{version}/multiplayer/select_class
""")

	leave_lines: str = next(queue.leave_lines for queue in queues() if queue.mode == "multiplayer")
	write_versioned_function("multiplayer/host/leave", f"""
execute unless score @s {ns}.mp.in_game matches 1 run return fail
{leave_lines.strip()}
function {ns}:v{version}/player/fx_reset
""", tags=[f"{tag}/leave"])

