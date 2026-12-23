""" Per-gamemode sidebar HUDs.

Each mode has its own `multiplayer/gamemodes/<mode>/sidebar`, which lists its rows in `<ns>:temp sidebar` and rebuilds everything.
A score follows by itself at each refresh, so a rebuild is only needed when a row's text changes: a team, a state, a player.

A row is exactly [left half, right half], since bs.sidebar drops a third component.
"""
# Imports
from dataclasses import dataclass

from stewbeet import Mem, write_versioned_function

from ...helpers.text import Text
from ..gamemodes.base import TEAMS
from ..gamemodes.bomb.demo.rounds import TIEBREAK_ROUND


# Classes
@dataclass(frozen=True)
class RowState:
	""" One state of a sidebar row: the score value it shows for, then its right half. """
	value: int
	name: str
	color: str
	emoji: str = ""

	@property
	def component(self) -> str:
		return f'["{self.emoji}",{{text:"{self.name}",color:"{self.color}"}}]'


HILL_HOLDERS: tuple[RowState, ...] = (
	RowState(value=0, name="Nobody", color="gray"),
	RowState(value=1, name="Red", color="red"),
	RowState(value=2, name="Blue", color="blue"),
	RowState(value=3, name="Contested", color="yellow"),
)
""" Who holds the hardpoint (`#zone_holder`). """
DEMO_SITE_STATES: tuple[RowState, ...] = (
	RowState(value=0, name="Intact", color="white", emoji="🔹 "),
	RowState(value=1, name="PLANTED", color="red", emoji="💣 "),
	RowState(value=2, name="Destroyed", color="gray", emoji="💥 "),
)
""" State of a demolition bomb site, read off its marker (`mgs.demo_state`). """
POINT_COLORS: tuple[str, ...] = ("gray", "red", "blue", "yellow")
""" Color of a domination point's letter by `mp.zone_holder`. """


# Functions
def write_multiplayer_sidebar() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	add: str = f"data modify storage {ns}:temp sidebar.rows append value"
	build: str = f"function {ns}:v{version}/multiplayer/build_sidebar with storage {ns}:temp sidebar"
	timer: str = (
		f'[" ⏱ ",'
		f'[{{score:{{name:"#timer_min",objective:"{ns}.data"}},"color":"yellow"}},'
		f'{{text:":"}},'
		f'{{score:{{name:"#timer_tens",objective:"{ns}.data"}}}},'
		f'{{score:{{name:"#timer_ones",objective:"{ns}.data"}}}}]]'
	)
	first_to: str = f'[{{text:" First to ",color:"gray"}},{{score:{{name:"#score_limit",objective:"{ns}.data"}},color:"white"}}]'

	write_versioned_function("multiplayer/build_sidebar", f"""
scoreboard players reset * {ns}.sidebar
$function #bs.sidebar:create {{objective:"{ns}.sidebar",display_name:$(title),contents:$(rows)}}
scoreboard objectives setdisplay sidebar.team.red {ns}.sidebar
scoreboard objectives setdisplay sidebar.team.blue {ns}.sidebar
scoreboard objectives setdisplay sidebar.team.gold {ns}.sidebar
""")

	# Players ranked by kills, up to 10; runs every second and on kills.
	ffa: str = f"""
data modify storage {ns}:temp sidebar set value {{title:{{text:"Free For All",color:"gold",bold:true}},rows:[{timer}," ",{first_to}," "]}}

scoreboard players set @a {ns}.mp.ffa_rank 0
tag @a[scores={{{ns}.mp.in_game=1..}}] add {ns}.ffa_candidate
"""
	for i in range(1, 11):
		ffa += f"""
execute unless entity @a[tag={ns}.ffa_candidate] run return run {build}
scoreboard players set #ffa_max {ns}.data -1
execute as @a[tag={ns}.ffa_candidate] run scoreboard players operation #ffa_max {ns}.data > @s {ns}.mp.kills
tag @a remove {ns}.ffa_top
execute as @a[tag={ns}.ffa_candidate] if score @s {ns}.mp.kills = #ffa_max {ns}.data run tag @s add {ns}.ffa_top
execute as @p[tag={ns}.ffa_top,sort=arbitrary] run scoreboard players set @s {ns}.mp.ffa_rank {i}
tag @a[tag={ns}.ffa_top] remove {ns}.ffa_top
execute as @a[scores={{{ns}.mp.ffa_rank={i}}}] run tag @s remove {ns}.ffa_candidate
{add} [[{{text:" {i}. ",color:"gold"}},{Text.player(ns, f"@a[scores={{{ns}.mp.ffa_rank={i}}}]", color="yellow")}],{{score:{{name:"@a[scores={{{ns}.mp.ffa_rank={i}}}]",objective:"{ns}.mp.kills"}},color:"white"}}]
"""
	ffa += f"""
tag @a remove {ns}.ffa_candidate
{build}
"""
	write_versioned_function("multiplayer/gamemodes/ffa/sidebar", ffa)

	write_versioned_function("multiplayer/gamemodes/tdm/sidebar", f"""
{team_rows("Team Deathmatch", timer)}
{add} {first_to}
{build}
""")

	## The letters of the points on one row, each in the color of its holder.
	letters: str = "\n".join(
		f'execute as @e[type=minecraft:marker,tag={ns}.dom_label_{letter}] run function {ns}:v{version}/multiplayer/gamemodes/dom/sidebar_point {{letter:"{letter}"}}'
		for letter in ("A", "B", "C", "D", "E")
	)
	write_versioned_function("multiplayer/gamemodes/dom/sidebar", f"""
{team_rows("Domination", timer)}
{add} [{{text:" Points",color:"gray"}},[""]]
{letters}
{add} " "
{add} {first_to}
{build}
""")
	write_versioned_function("multiplayer/gamemodes/dom/sidebar_point", "\n".join(
		f'$execute if score @s {ns}.mp.zone_holder matches {holder} run data modify storage {ns}:temp sidebar.rows[-1][1] append value {{text:"  $(letter)",color:"{color}",bold:true}}'
		for holder, color in enumerate(POINT_COLORS)
	))

	hill_rows: str = "\n".join(
		f'execute if score #zone_holder {ns}.data matches {holder.value} run {add} [[{{text:" Zone ",color:"gray"}},{{text:"",color:"yellow"}}],{holder.component}]'
		for holder in HILL_HOLDERS
	)
	write_versioned_function("multiplayer/gamemodes/hp/sidebar", f"""
{team_rows("Hardpoint", timer)}
{hill_rows}
data modify storage {ns}:temp sidebar.rows[-1][0][1].text set from storage {ns}:temp _hp_pos.label
{add} [{{text:" Moves in",color:"gray"}},[{{score:{{name:"#hp_rotate_sec",objective:"{ns}.data"}},color:"white"}},{{text:"s",color:"gray"}}]]
{add} " "
{add} {first_to}
{build}
""")

	## The ⏱ row is the round clock, then the fuse once planted.
	bomb: str = '[" 💣 ",{text:"Bomb",color:"gray"}]'
	write_versioned_function("multiplayer/gamemodes/snd/sidebar", f"""
{team_rows("Search & Destroy", timer)}
{add} [{{text:" Round ",color:"gray"}},{{score:{{name:"#snd_round",objective:"{ns}.data"}},color:"white"}}]
{attack_rows("#snd_attackers")}
execute if score #snd_bomb_state {ns}.data matches 0 unless entity @a[tag={ns}.snd_carrier] run {add} [{bomb},{{text:"Loose",color:"gray"}}]
execute if score #snd_bomb_state {ns}.data matches 0 if entity @a[tag={ns}.snd_carrier] run {add} [{bomb},{{text:"Carried",color:"gold"}}]
execute if score #snd_bomb_state {ns}.data matches 2 run {add} [{bomb},{{text:"PLANTED",color:"red",bold:true}}]
{add} " "
{add} [{{text:" First to ",color:"gray"}},{{score:{{name:"#snd_win_threshold",objective:"{ns}.data"}},color:"white"}}]
{build}
""")

	## The ⏱ row is the round clock, frozen while a bomb is down. Each site is intact, planted or destroyed on its own.
	site_rows: str = "\n".join(
		f'execute if entity @e[type=minecraft:marker,tag={ns}.demo_site_{letter},scores={{{ns}.demo_state={state.value}}}] '
		f'run {add} [{{text:" Site {letter}",color:"{state.color}"}},{state.component}]'
		for letter in ("A", "B")
		for state in DEMO_SITE_STATES
	)
	write_versioned_function("multiplayer/gamemodes/demo/sidebar", f"""
{team_rows("Demolition", timer)}
{add} [{{text:" Round ",color:"gray"}},{{score:{{name:"#demo_round",objective:"{ns}.data"}},color:"white"}}]
{attack_rows("#demo_attackers")}
execute if score #demo_round {ns}.data matches {TIEBREAK_ROUND}.. run data modify storage {ns}:temp sidebar.rows[-1][0] set value [" ⚡ ",{{text:"Decider",color:"gold"}}]
{add} " "
{site_rows}
{build}
""")


def team_rows(title: str, timer: str) -> str:
	""" Command opening the sidebar of a team mode: the clock, then both scores. """
	ns: str = Mem.ctx.project_id
	red, blue = (
		f'[["", " {emoji} ",{{text:"{name}",color:"{color}"}}],[" ",{{score:{{name:"#{color}",objective:"{ns}.mp.team"}},color:"white"}}]]'
		for emoji, (name, color) in zip("🔴🔵", TEAMS.values(), strict=True)
	)
	return f'data modify storage {ns}:temp sidebar set value {{title:{{text:"{title}",color:"gold",bold:true}},rows:[{timer}," ",{red},{blue}," "]}}'


def attack_rows(attackers: str) -> str:
	""" Commands adding the row of the attacking side.

	Args:
		attackers: Fake player holding its team.
	"""
	ns: str = Mem.ctx.project_id
	return "\n".join(
		f'execute if score {attackers} {ns}.data matches {team} run data modify storage {ns}:temp sidebar.rows append value [[" ⚔ ",{{text:"Attack",color:"gray"}}],{{text:"{name}",color:"{color}"}}]'
		for team, (name, color) in TEAMS.items()
	)

