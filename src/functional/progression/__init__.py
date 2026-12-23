""" Cosmetic leveling, shared by Multiplayer and Zombies.

Cosmetic: the only thing a level unlocks is the Zombies knife camos (`zombies/player/knife_camo.py`), and there is no cap and no prestige.
Each side keeps its own independent level, shown on the vanilla XP bar and in front of the player's name in every message the pack prints.

This package owns the curve and the display. The award *sites* live with the mode that fires them,
`multiplayer/xp.py` and `zombies/xp.py`, and the award *values* all live in `awards.py`. `Xp` itself is in
`xp.py` so the advancements package can pay through it without closing an import cycle.

[advancements] hangs the challenge tree off the same award functions: one advancement tab, three branches,
and counters fed from inside `award_<key>` so no award site is touched.
"""
# Imports
from stewbeet import (
	Mem,
	write_load_file,
	write_tag,
	write_tick_file,
	write_versioned_function,
)

from .advancements import Advancements, generate_advancements
from .curve import PARK_LEVEL, Curve
from .xp import EARNER_TAG, SIDES, TABLES, Xp

__all__ = ["EARNER_TAG", "SIDES", "TABLES", "Advancements", "Curve", "Xp", "generate_progression"]


# Functions
def generate_progression() -> None:
	""" Write the objectives, the curve functions for both sides, the bar macro and the re-assert tick. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## All dummy, so they survive reloads, restarts and offline players. multiplayer/start and zombies/stop reset objectives by name,
	## so no per-match wipe catches these; xp_session is cleared on entering a match or a mission.
	write_load_file(f"""
# xp_total is authoritative; xp_level and xp_prog are caches derived from it.
scoreboard objectives add {ns}.mp.xp_total dummy
scoreboard objectives add {ns}.mp.xp_level dummy
scoreboard objectives add {ns}.mp.xp_prog dummy
scoreboard objectives add {ns}.mp.xp_session dummy
scoreboard objectives add {ns}.zb.xp_total dummy
scoreboard objectives add {ns}.zb.xp_level dummy
scoreboard objectives add {ns}.zb.xp_prog dummy
scoreboard objectives add {ns}.zb.xp_pts_prev dummy
scoreboard objectives add {ns}.zb.xp_spent_acc dummy

# Vanilla XP of a player whose bar shows a level of the pack, given back once they leave their game.
scoreboard objectives add {ns}.vanilla.level dummy
scoreboard objectives add {ns}.vanilla.points dummy
""")

	## Fired as the player who levelled, with the side in `storage {ns}:signals on_level_up`.
	write_tag("progression/on_level_up", Mem.ctx.data[ns].function_tags, [])

	for side, label in SIDES.items():
		Curve.write(ns, version, side, label, modes=("mp", "mi") if side == "mp" else ("zb",))
		Curve.write_award_functions(ns, version, side, TABLES[side], Advancements.stat_lines(side))

	## Order matters: `xp set <n> points` scales n by the cost of the current level, so the level is parked at 130 (cost exactly 1012)
	## before the fill is written, and only then set to what the player should see.
	write_versioned_function("progression/apply_bar", f"""
execute unless score @s {ns}.vanilla.level matches 0.. store result score @s {ns}.vanilla.points run xp query @s points
execute unless score @s {ns}.vanilla.level matches 0.. store result score @s {ns}.vanilla.level run xp query @s levels

xp set @s {PARK_LEVEL} levels
$xp set @s $(points) points
$xp set @s $(level) levels
""")

	## There is no event for the client's XP changing, and a stray orb or a furnace would show a level nobody earned.
	## Multiplayer kills loose orbs during a match; this covers everything else.
	write_versioned_function("progression/tick_player", f"""
execute unless score @s {ns}.mp.xp_level matches 1.. run function {ns}:v{version}/progression/mp/init
execute unless score @s {ns}.zb.xp_level matches 1.. run function {ns}:v{version}/progression/zb/init

function {ns}:v{version}/progression/zb/refresh_bar
function {ns}:v{version}/progression/mp/refresh_bar
execute if score @s {ns}.vanilla.level matches 0.. unless score @s {ns}.mp.in_game matches 1 unless score @s {ns}.mi.in_game matches 1 unless score @s {ns}.zb.in_game matches 1 run function {ns}:v{version}/progression/give_back_vanilla
""")

	write_versioned_function("progression/give_back_vanilla", f"""
execute store result storage {ns}:temp _xp.level int 1 run scoreboard players get @s {ns}.vanilla.level
execute store result storage {ns}:temp _xp.points int 1 run scoreboard players get @s {ns}.vanilla.points
function {ns}:v{version}/progression/set_vanilla with storage {ns}:temp _xp
scoreboard players reset @s {ns}.vanilla.level
""")
	write_versioned_function("progression/set_vanilla", """
$xp set @s $(level) levels
$xp set @s $(points) points
""")

	write_tick_file(f"""
# Once a second (see progression/tick_player).
scoreboard players operation #xp_sec_tick {ns}.data = #total_tick {ns}.data
scoreboard players operation #xp_sec_tick {ns}.data %= #20 {ns}.data
execute if score #xp_sec_tick {ns}.data matches 0 as @a run function {ns}:v{version}/progression/tick_player
""")

	## Admin entry point: rebuild every player's level from their banked XP, so retuning awards never loses progress.
	write_versioned_function("progression/recompute_all", f"""
execute as @a run function {ns}:v{version}/progression/mp/recompute
execute as @a run function {ns}:v{version}/progression/zb/recompute
""")

	## Last: its tree observes the award functions and references the reward functions it writes.
	generate_advancements()

