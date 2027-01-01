""" Where multiplayer grants XP: the two events not tied to a single gamemode.

Kills come through the shared `signals/on_kill` tag, so one listener covers all six modes.
The match bonus hangs off `multiplayer/on_game_end`, which `multiplayer/stop` fires while `mp.in_game` and the team scores are still valid.

Objective XP (captures, hills, plants, defuses, round wins) is granted where the objective resolves, in each gamemode's file.
Most of those functions run as a marker, and the award must sit at a precise point in the sequence.
"""
# Imports
from stewbeet import Mem, write_versioned_function

from ..progression import Advancements, Xp

# Constants
WINNER_TAG: str = "xp_winner"
""" Set on whoever took the match, until every listener of `multiplayer/on_game_end` has run.
FFA tags its own winner in `ffa/player_wins`; `multiplayer/stop` tags a team from the final score. """


# Functions
def generate_multiplayer_xp() -> None:
	""" Write the kill listener and the end-of-match bonus. """
	ns: str = Mem.ctx.project_id

	## Run as the killer; both death paths set #mp_kill_headshot before this (simulate_death from the payload, vanilla_kill_credit zeroes it).
	## The guards matter: the same signal fires for zombies and missions kills, and for a mob killed on the map.
	write_versioned_function("multiplayer/xp/on_kill", f"""
execute unless data storage {ns}:multiplayer game{{state:"active"}} run return fail
execute unless score @s {ns}.mp.in_game matches 1 run return fail
execute unless entity @a[tag={ns}.temp_victim] run return fail

{Xp.give("mp", "kill")}
execute if score #mp_kill_headshot {ns}.data matches 1 run {Xp.give("mp", "headshot")}
""", tags=[f"{ns}:signals/on_kill"])

	## Run from multiplayer/stop, before the ranked stats line reads xp_session and before mp.in_game is cleared;
	## it shows in each player's `+N XP`.
	write_versioned_function("multiplayer/xp/on_game_end", f"""
execute if score #mp_played {ns}.data matches 0 run return 0

{Xp.give("mp", "match_win", f"@a[scores={{{ns}.mp.in_game=1}},tag={ns}.{WINNER_TAG}]")}
{Xp.give("mp", "match_loss", f"@a[scores={{{ns}.mp.in_game=1}},tag=!{ns}.{WINNER_TAG}]")}
{Advancements.match_end_lines(WINNER_TAG)}
""", tags=[f"{ns}:multiplayer/on_game_end"])

