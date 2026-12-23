""" Base for the five multiplayer game-mode variants (FFA, TDM, DOM, HP, SnD): removes the per-file ns/version boilerplate and the repeated `multiplayer/gamemodes/<key>/` path prefix. """
# Imports
from abc import ABC, abstractmethod

from stewbeet import McFunction, Mem, write_versioned_function

# Constants
TEAMS: dict[int, tuple[str, str]] = {1: ("Red", "red"), 2: ("Blue", "blue")}
""" Display name and color of a team, by its `mp.team` score. """
VICTORY: str = '{"text":"VICTORY","color":"gold","bold":true}'
DEFEAT: str = '{"text":"DEFEAT","color":"red","bold":true}'


# Classes
class GameModeVariant(ABC):
	""" Abstract base for one multiplayer game mode.

	Subclasses set :attr:`key` (e.g. ``"tdm"``) and implement :meth:`generate`.
	They write their functions through :meth:`sub`, which prepends the shared path so each variant only names the leaf.
	"""

	#: Short identifier used in the function path (e.g. "ffa", "tdm", "dom", "hp", "snd").
	key: str = ""

	@property
	def ns(self) -> str:
		""" The project namespace (e.g. ``"mgs"``), read lazily since `Mem.ctx` only exists mid-pipeline. """
		return Mem.ctx.project_id

	@property
	def version(self) -> str:
		""" The project version string (e.g. ``"5.1.0"``). """
		return Mem.ctx.project_version

	@property
	def prefix(self) -> str:
		""" The shared versioned path prefix for this variant's functions. """
		return f"multiplayer/gamemodes/{self.key}"

	def sub(self, name: str, body: McFunction) -> None:
		""" Write one of this variant's functions at ``<prefix>/<name>``. """
		write_versioned_function(f"{self.prefix}/{name}", body)

	def write_team_kill(self) -> None:
		""" Write the `on_kill` of a mode where a kill is also a point for the team. """
		self.sub("on_kill", f"""
scoreboard players add @s {self.ns}.mp.kills 1
execute if score @s {self.ns}.mp.team matches 1 run scoreboard players add #red {self.ns}.mp.team 1
execute if score @s {self.ns}.mp.team matches 2 run scoreboard players add #blue {self.ns}.mp.team 1

function #bs.sidebar:refresh {{objective:"{self.ns}.sidebar"}}

function {self.ns}:v{self.version}/multiplayer/check_team_win
""")

	@abstractmethod
	def generate(self) -> None:
		""" Emit all functions/tags for this variant. """
		raise NotImplementedError

	def __call__(self) -> None:
		self.generate()


# Functions
def team_score_text() -> str:
	""" SNBT of both scores, each in its team's color. """
	red, blue = (
		f'{{"score":{{"name":"#{color}","objective":"{Mem.ctx.project_id}.mp.team"}},"color":"{color}","bold":true}}'
		for _, color in TEAMS.values()
	)
	return f'["",{red},{{"text":"  -  ","color":"gray"}},{blue}]'

