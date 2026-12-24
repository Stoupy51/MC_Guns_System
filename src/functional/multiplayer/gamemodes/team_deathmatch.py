""" Team deathmatch: first team to the kill limit wins. """
# Imports
from ...helpers import MGS_TAG
from .base import GameModeVariant


# Classes
class TeamDeathmatch(GameModeVariant):
	""" Team Deathmatch: first team to the score limit wins. Kills are scored by the
	shared on_kill signal in game.py (kill -> +1 team -> check limit). """

	key = "tdm"

	def generate(self) -> None:
		ns: str = self.ns
		version: str = self.version

		self.sub("setup", f"""
# Players with no team are assigned one, so team scores can rise.
execute as @a[scores={{{ns}.mp.in_game=1,{ns}.mp.team=0}}] run function {ns}:v{version}/multiplayer/auto_assign_team

tellraw @a[scores={{{ns}.mp.in_game=1..}}] [{MGS_TAG},{{"text":"Team Deathmatch! First team to the score limit wins!","color":"yellow"}}]
""")

		## Scoring is done by the kill signal.
		self.sub("tick", "# TDM scoring handled by kill signal")

		self.write_team_kill()

		self.sub("cleanup", "# Nothing to clean up for TDM")

# Functions
def generate_team_deathmatch() -> None:
	""" Module-level entry point (preserved signature); delegates to :class:`TeamDeathmatch`. """
	TeamDeathmatch()()

