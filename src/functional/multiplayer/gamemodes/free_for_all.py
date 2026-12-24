""" Free-for-all: every player scores on their own. """
# Imports
from ...helpers import MGS_TAG
from ...helpers.text import Text
from ...helpers.titles import TitleTimes
from ..xp import WINNER_TAG
from .base import DEFEAT, VICTORY, GameModeVariant


# Classes
class FreeForAll(GameModeVariant):
	""" Free-For-All: no teams, first player to the personal kill limit wins. """

	key = "ffa"

	def generate(self) -> None:
		ns: str = self.ns
		version: str = self.version

		## No team colours; general spawns only.
		self.sub("setup", f"""
# Only red and blue leave: players stay on {ns}.ffa, which hides nametags and enables friendly fire.
team leave @a[team={ns}.red]
team leave @a[team={ns}.blue]
scoreboard players set @a[scores={{{ns}.mp.in_game=1}}] {ns}.mp.team 0
tellraw @a[scores={{{ns}.mp.in_game=1..}}] [{MGS_TAG},{{"text":"Free-For-All! Everyone for themselves!","color":"yellow"}}]
""")

		self.sub("tick", "# FFA scoring handled by kill signal")

		self.sub("player_wins", f"""
# FFA has no team score for multiplayer/xp/on_game_end, so the winner is marked here.
tag @s add {ns}.{WINNER_TAG}

tellraw @a[scores={{{ns}.mp.in_game=1..}}] ["","🏆 ",{Text.player(ns, "@s", color="gold", bold="true")}," ",{{"text":"wins!","color":"gold","bold":true}}]
{TitleTimes.BANNER.cmd(f"@a[scores={{{ns}.mp.in_game=1..}}]")}
title @a[scores={{{ns}.mp.in_game=2}}] title "🏆"
title @a[scores={{{ns}.mp.in_game=1..}}] subtitle ["",{Text.player(ns, "@s", color="gold")},"   ",{{"score":{{"name":"@s","objective":"{ns}.mp.kills"}},"color":"green"}},{{"text":" kills","color":"gray"}}]
title @a[scores={{{ns}.mp.in_game=1}},tag=!{ns}.{WINNER_TAG}] title {DEFEAT}
title @s title {VICTORY}

function {ns}:v{version}/multiplayer/request_end
""")

		## +1 personal score, no team score.
		self.sub("on_kill", f"""
scoreboard players add @s {ns}.mp.kills 1

function {ns}:v{version}/multiplayer/gamemodes/ffa/sidebar

execute store result score #score_limit {ns}.data run data get storage {ns}:multiplayer game.score_limit
execute if score @s {ns}.mp.kills >= #score_limit {ns}.data run function {ns}:v{version}/multiplayer/gamemodes/ffa/player_wins
""")

		self.sub("cleanup", "# Nothing to clean up for FFA")

# Functions
def generate_free_for_all() -> None:
	""" Module-level entry point (preserved signature); delegates to :class:`FreeForAll`. """
	FreeForAll()()

