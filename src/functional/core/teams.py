""" The vanilla teams every mode assigns players to.

Created at load rather than at game start: the Manage Players menu assigns a team before any game exists, and a mid-game /reload can't leave them missing.
"""
# Imports
from dataclasses import dataclass

from stewbeet import McFunction, Mem, write_load_file


# Classes
@dataclass(frozen=True)
class TeamDef:
	""" One vanilla team: its suffix under the project namespace and its display rules. """
	suffix: str
	color: str
	friendly_fire: bool
	nametag_visibility: str
	prefix: str = ""


# Constants
MULTIPLAYER_PREFIX: str = '{"text":"[MP] ","color":"gray"}'
MISSIONS_PREFIX: str = '{"text":"[Mission] ","color":"gray"}'

TEAMS: list[TeamDef] = [
	TeamDef(suffix="red",     color="red",      friendly_fire=False, nametag_visibility="hideForOtherTeams", prefix=MULTIPLAYER_PREFIX),
	TeamDef(suffix="blue",    color="blue",     friendly_fire=False, nametag_visibility="hideForOtherTeams", prefix=MULTIPLAYER_PREFIX),
	TeamDef(suffix="ffa",     color="gold",   friendly_fire=True,  nametag_visibility="never", prefix=MULTIPLAYER_PREFIX),
	TeamDef(suffix="zombies", color="yellow",   friendly_fire=False, nametag_visibility="hideForOtherTeams"),
	TeamDef(suffix="missions", color="aqua",    friendly_fire=False, nametag_visibility="hideForOtherTeams", prefix=MISSIONS_PREFIX),
	TeamDef(suffix="mi_mobs", color="dark_red", friendly_fire=True,  nametag_visibility="always"),
	TeamDef(suffix="downed",  color="gold",     friendly_fire=False, nametag_visibility="never"),
]
""" Every team shared across modes. Sidebars show per team color, so the teams of different modes never share a color. The escort horde team lives with the escort code (it is AI-only). """


# Functions
def write_teams() -> None:
	ns: str = Mem.ctx.project_id

	shared_teams: McFunction = """
# Shared vanilla teams
"""
	for team in TEAMS:
		shared_teams += f"""
team add {ns}.{team.suffix}
team modify {ns}.{team.suffix} color {team.color}
team modify {ns}.{team.suffix} friendlyFire {str(team.friendly_fire).lower()}
team modify {ns}.{team.suffix} nametagVisibility {team.nametag_visibility}
team modify {ns}.{team.suffix} deathMessageVisibility never
"""
		if team.prefix:
			shared_teams += f"team modify {ns}.{team.suffix} prefix {team.prefix}\n"
	write_load_file(shared_teams)

