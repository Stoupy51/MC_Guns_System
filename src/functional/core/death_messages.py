""" The random death and kill lines of Multiplayer and Missions.

Each is run as the victim, tagged {ns}.temp_victim for a kill line, whose killer is tagged {ns}.temp_killer.
"""
# Imports
from dataclasses import dataclass

from stewbeet import Mem, write_versioned_function

from ...config.stats.keys import BASE_WEAPON
from ..helpers.pictures import KILL_ICONS
from ..helpers.text import Text

# Constants
SELF_DEATH_LINES: tuple[str, ...] = (
	"made a terrible mistake",
	"forgot how gravity works",
	"played themselves",
	"left the battlefield",
	"embraced the void",
)
""" For a death nobody caused: out of bounds, environment. """

SELF_KILL_LINES: tuple[str, ...] = (
	"blew themselves up",
	"got a taste of their own medicine",
	"found out the blast radius the hard way",
	"didn't throw the grenade far enough",
	"is their own worst enemy",
)
""" For a death by one's own grenade, RPG or explosion. """

KILL_VERBS: tuple[tuple[str, str], ...] = (
	("eliminated",  ""),
	("took down",   ""),
	("dispatched",  ""),
	("sent",        "to the shadow realm"),
	("wiped",       "off the map"),
)
""" What comes before and after the victim's name. """


# Classes
@dataclass(frozen=True)
class KillCopy:
	""" One way a kill line is sent. """
	audience: str
	killer: str
	""" Component naming the killer. """
	condition: str = ""
	""" Extra `execute` clauses, with their leading space. """
	kill_xp: int = 0
	""" XP the line announces, 0 for none. """
	headshot_xp: int = 0


# Functions
def write_kill_icon() -> None:
	""" Write the function choosing what the next kill line shows between both names, from an item id. """
	ns: str = Mem.ctx.project_id
	write_versioned_function("shared/set_kill_icon", f"""
$data modify storage {ns}:temp kill_icon set value [" ",{KILL_ICONS.component(f"$({BASE_WEAPON})")}]
""")


def kill_icon_lines(death: str) -> str:
	""" Commands showing the weapon of a death in its kill line, or nothing when it had none.

	Args:
		death: Path in `<ns>:temp` of the damage signal that killed.
	"""
	ns: str = Mem.ctx.project_id
	return f"""
data modify storage {ns}:temp kill_icon set value ""
execute if data storage {ns}:temp {death}.weapon.stats.{BASE_WEAPON} run function {ns}:v{Mem.ctx.project_version}/shared/set_kill_icon with storage {ns}:temp {death}.weapon.stats
""".strip()
def write_death_messages(mode: str, audience: str, kill_copies: list[KillCopy]) -> None:
	""" Write `{mode}/random_death_message`, `random_self_kill_message` and `random_kill_message`.

	The kill line shows the headshot marker when #mp_kill_headshot is 1, and the weapon left in `kill_icon`.
	"""
	ns: str = Mem.ctx.project_id

	for name, lines in (("random_death_message", SELF_DEATH_LINES), ("random_self_kill_message", SELF_KILL_LINES)):
		write_random_message(f"{mode}/{name}", len(lines), [
			f'execute if score #random_message {ns}.data matches {index} run tellraw {audience} ["",{Text.player(ns, "@s")}," ",{{"text":"{line}","color":"gray"}}]'
			for index, line in enumerate(lines, start=1)
		])

	# Each verb exists with and without the headshot marker, since a tellraw cannot be appended to after it is sent.
	# Every copy shares the #random_message guard, so the verb matches.
	write_random_message(f"{mode}/random_kill_message", len(KILL_VERBS), [
		kill_command(index, headshot=headshot, copy=copy)
		for index in range(1, len(KILL_VERBS) + 1)
		for headshot in (True, False)
		for copy in kill_copies
	])


def write_random_message(path: str, choices: int, commands: list[str]) -> None:
	""" Write a function drawing #random_message, then running the commands guarded on it. """
	ns: str = Mem.ctx.project_id
	newline: str = "\n"
	write_versioned_function(path, f"""
execute store result score #random_message {ns}.data run random value 1..{choices}
{newline.join(commands)}
""")


def kill_command(index: int, *, headshot: bool, copy: KillCopy) -> str:
	""" The `tellraw` of one verb, headshot state and copy. """
	ns: str = Mem.ctx.project_id
	verb, tail = KILL_VERBS[index - 1]
	end: str = f',[" ",{{"text":"{tail}","color":"gray"}}]' if tail else ""
	marker: str = ',[" ",{"text":"💀","color":"white"}]' if headshot else ""
	if headshot and copy.headshot_xp:
		marker += ',{"text":" HEADSHOT","color":"red","bold":true}'
	earned: int = copy.kill_xp + (copy.headshot_xp if headshot else 0)
	xp: str = f',[" ",{{"text":"+{earned} XP","color":"gold"}}]' if earned else ""
	return (
		f"execute if score #random_message {ns}.data matches {index}"
		f" if score #mp_kill_headshot {ns}.data matches {int(headshot)}{copy.condition}"
		f' run tellraw {copy.audience} ["",{copy.killer},{{"storage":"{ns}:temp","nbt":"kill_icon","interpret":true}}," ",{{"text":"{verb}","color":"gray"}}'
		f',[" ",{Text.player(ns, f"@a[tag={ns}.temp_victim]")}]{end}{marker}{xp}]'
	)

