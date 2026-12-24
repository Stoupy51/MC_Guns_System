""" The ranking every mode ends on: a table in the chat, one line per player. """
# Imports
from dataclasses import dataclass

from stewbeet import Mem, write_versioned_function

from .table import at_right, blank
from .text import Text

# Constants
PLACE_WIDTH: int = 26
STAT_WIDTH: int = 46
""" Pixels of the columns. """


# Classes
@dataclass(frozen=True)
class RankedStat:
	""" One column of numbers, under its title. """
	objective: str
	""" Without the project's namespace. """
	title: str
	color: str
	sign: str = ""


# Functions
def ranking_lines(path: str, mode: str, stats: tuple[RankedStat, ...], *, side: str = "mp") -> str:
	""" Write the functions of a ranking, and return the commands announcing it to the players of the mode.

	Args:
		path:  Where the functions go, like `multiplayer/announce_stats`.
		mode:  Score prefix of the mode, like `mp`.
		stats: The first one ranks the players, highest first.
		side:  Which of the two levels is shown in front of a name, `mp` or `zb`.
	"""
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	rank_objective: str = f"{ns}.{stats[0].objective}"
	left: str = f"@a[tag={ns}.stat_cand]"
	titles: str = ",".join(at_right(f'{{text:"{stat.title}",color:"gray"}}', STAT_WIDTH) for stat in stats)
	numbers: str = ",".join(at_right(f'{{text:"{stat.sign}$(n{index})",color:"{stat.color}"}}', STAT_WIDTH) for index, stat in enumerate(stats))
	read_numbers: str = "\n".join(
		f"execute store result storage {ns}:temp _rank.n{index} int 1 run scoreboard players get @s {ns}.{stat.objective}"
		for index, stat in enumerate(stats)
	)

	write_versioned_function(f"{path}_iter", f"""
execute unless entity {left} run return 0

# These objectives never go negative, so 0 is a safe floor.
scoreboard players set #stat_max {ns}.data 0
scoreboard players operation #stat_max {ns}.data > {left} {rank_objective}

# One player with that score; #stat_found keeps ties from printing at once.
scoreboard players set #stat_found {ns}.data 0
execute as {left} if score @s {rank_objective} = #stat_max {ns}.data if score #stat_found {ns}.data matches 0 run function {ns}:v{version}/{path}_one

# A candidate with no score matches nothing and would recurse forever, so stragglers are dropped.
execute if score #stat_found {ns}.data matches 0 run return run tag @a remove {ns}.stat_cand

# Depth is bounded by the player count.
function {ns}:v{version}/{path}_iter
""")

	write_versioned_function(f"{path}_one", f"""
# Run as the highest-scoring player not yet announced.
scoreboard players set #stat_found {ns}.data 1
scoreboard players add #stat_rank {ns}.data 1
tag @s remove {ns}.stat_cand

execute store result storage {ns}:temp _rank.place int 1 run scoreboard players get #stat_rank {ns}.data
{read_numbers}
function {ns}:v{version}/{path}_say with storage {ns}:temp _rank
""")
	write_versioned_function(f"{path}_say", f"""
$tellraw @a[scores={{{ns}.{mode}.in_game=1..}}] ["",{at_right('{text:"#$(place)",color:"gold"}', PLACE_WIDTH)},{numbers},"   ",{Text.player(ns, "@s", side=side)}]
""")

	return f"""
tellraw @a[scores={{{ns}.{mode}.in_game=1..}}] ["",{blank(PLACE_WIDTH)},{titles}]
scoreboard players set #stat_rank {ns}.data 0
tag @a[scores={{{ns}.{mode}.in_game=1}}] add {ns}.stat_cand
function {ns}:v{version}/{path}_iter
tag @a remove {ns}.stat_cand
tellraw @a[scores={{{ns}.{mode}.in_game=1..}}] ""
""".strip()

