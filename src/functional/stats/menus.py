""" The stats dialogs: one player's page per mode, and the known players. Built per viewer from `mgs:stats`. """
# Imports
import re
from dataclasses import dataclass
from itertools import zip_longest

from stewbeet import Mem, write_versioned_function

from ...config.catalogs import TRIG_PLAYER_STATS_BASE, TRIG_PLAYERS_PAGE_BASE
from ..helpers.dialogs import Dialogs
from ..helpers.table import DIGIT, blank, text_width
from ..multiplayer.gamemodes.dispatch import GAMEMODE_NAMES, GAMEMODES
from .catalog import MODES, MULTIPLAYER, StatMode


# Classes
@dataclass(frozen=True)
class Ratio:
	""" A value computed at display, shown with one decimal. """
	field: str
	label: str
	numerator: str
	denominator: str
	scale: int
	""" 10 for a plain ratio, 1000 for a percentage. """
	suffix: str = ""


# Constants
PAGE_SIZE: int = 30
""" Players listed per page. """
PAGE_COLUMNS: int = 3
STAT_PAGES: int = 4
""" Trigger values reserved per player, one per mode and a spare, so `TRIG_PLAYER_STATS_BASE + index * 4 + mode`. """
ACCURACY: Ratio = Ratio(field="accuracy", label="Accuracy", numerator="hits", denominator="shots", scale=1000, suffix="%")
""" Bullets that hit a target over bullets fired. """
RATIOS: dict[str, tuple[Ratio, ...]] = {
	"zb": (ACCURACY,),
	"mp": (
		Ratio(field="kd", label="K/D", numerator="kills", denominator="deaths", scale=10),
		Ratio(field="win_rate", label="Win rate", numerator="wins", denominator="games", scale=1000, suffix="%"),
		ACCURACY,
	),
	"mi": (Ratio(field="kd", label="K/D", numerator="kills", denominator="deaths", scale=10), ACCURACY),
}
""" Per mode, the ratios computed at display. A zero denominator counts as 1. """
COLUMNS: dict[str, tuple[tuple[str, ...], tuple[str, ...]]] = {
	"zb": (
		("🧟 Games", "best_round", "rounds", "games", "time", "", "💰 Points", "points_earned", "points_spent", "",
			"🛠 On the map", "doors", "wallbuys", "boxes", "barricades", "power"),
		("⚔ Combat", "kills", "headshots", "accuracy", "shots", "hits", "downs", "deaths", "revives", "", "", "perks", "pap", "powerups", "traps"),
	),
	"mp": (
		("🏆 Matches", "games", "wins", "losses", "win_rate", "time", "", "🎮 Wins", *GAMEMODES),
		("⚔ Combat", "kills", "deaths", "kd", "headshots", "accuracy", "shots", "hits", "", "🎯 Objectives", "objectives", "captures", "plants", "defuses"),
	),
	"mi": (
		("🎯 Missions", "games", "completed", "time"),
		("⚔ Combat", "kills", "deaths", "kd", "headshots", "accuracy", "shots", "hits"),
	),
}
""" Per mode, the two columns of its page from top to bottom: the key of a stat or a ratio, a title, or an empty line. """
COLUMN_WIDTH: int = 168
""" In pixels, for the longest label and value. """
GUTTER: int = 24
VALUE_DIGITS: int = 8
""" Room for a value, in digits. """


# Functions
def write_stats_menus() -> None:
	""" Write the trigger entry points, the per-mode stats pages and the players list. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	base: str = f"{ns}:v{version}/stats/menu"

	write_versioned_function("stats/menu/mine", f"""
scoreboard players operation #st_i {ns}.data = @s {ns}.st.index
scoreboard players set #st_m {ns}.data 0
function {base}/view
""")

	write_versioned_function("stats/menu/view_trigger", f"""
scoreboard players operation #st_m {ns}.data = @s {ns}.player.config
scoreboard players remove #st_m {ns}.data {TRIG_PLAYER_STATS_BASE}
scoreboard players operation #st_i {ns}.data = #st_m {ns}.data
scoreboard players operation #st_i {ns}.data /= #{STAT_PAGES} {ns}.data
scoreboard players operation #st_m {ns}.data %= #{STAT_PAGES} {ns}.data
function {base}/view
""")

	## #st_i is the known index, #st_m the mode. An online player is snapshotted first, so their page is current.
	write_versioned_function("stats/menu/view", f"""
data modify storage {ns}:temp _sv set value {{}}
execute store result storage {ns}:temp _sv.i int 1 run scoreboard players get #st_i {ns}.data
function {base}/fetch with storage {ns}:temp _sv
execute unless data storage {ns}:temp _sv.p run return fail

{chr(10).join(f"execute if score #st_m {ns}.data matches {index} run function {base}/{mode.key}" for index, mode in enumerate(MODES))}
""")
	write_versioned_function("stats/menu/fetch", f"""
$execute as @a[scores={{{ns}.st.index=$(i)}}] run function {base}/refresh_self
$data modify storage {ns}:temp _sv.uuid set from storage {ns}:stats known[$(i)]
function {base}/fetch_entry with storage {ns}:temp _sv
""")
	write_versioned_function("stats/menu/fetch_entry", f'$data modify storage {ns}:temp _sv.p set from storage {ns}:stats players."$(uuid)"')
	write_versioned_function("stats/menu/refresh_self", f"""
data modify storage {ns}:temp _st_one set value {{}}
data modify storage {ns}:temp _st_one.uuid set from entity @s UUID
function {ns}:v{version}/stats/snapshot/by_uuid with storage {ns}:temp _st_one
""")

	## Macro {{key}}: puts in `<key>_pad` the dots in front of a value, three per digit it lacks. A value too long keeps none.
	write_versioned_function("stats/menu/dots", f"""
$data modify storage {ns}:temp _dots set value {{key:"$(key)",full:"{"..." * VALUE_DIGITS}"}}
$data modify storage {ns}:temp _dots.text set string storage {ns}:temp _sv.d.$(key)
execute store result storage {ns}:temp _dots.start int 3 run data get storage {ns}:temp _dots.text
$data modify storage {ns}:temp _sv.d.$(key)_pad set value ""
function {base}/dots_cut with storage {ns}:temp _dots
""")
	write_versioned_function("stats/menu/dots_cut", f"$data modify storage {ns}:temp _sv.d.$(key)_pad set string storage {ns}:temp _dots.full $(start)")

	for index, mode in enumerate(MODES):
		write_mode_page(ns, version, index, mode)
	write_players_page(ns, version)


def write_mode_page(ns: str, version: str, index: int, mode: StatMode) -> None:
	""" Write one mode's page: flatten the entry into `_sv.d`, turn each value into the text of its cell, then show the dialog. """
	base: str = f"{ns}:v{version}/stats/menu"
	flat: str = f"{ns}:temp _sv.d"

	## Every field starts at 0: an entry written before a stat existed lacks its key, and a missing macro argument fails the whole page.
	gamemode_keys: list[str] = [f"{gamemode}_{key}" for gamemode in GAMEMODES for key in ("games", "wins")] if mode is MULTIPLAYER else []
	defaults: str = ",".join(f"{key}:0" for key in [stat.key for stat in mode.stats] + gamemode_keys)
	prepare: list[str] = [
		f"data modify storage {flat} set value {{{defaults}}}",
		f"data modify storage {flat} merge from storage {ns}:temp _sv.p.{mode.key}",
		f"data modify storage {flat}.name set from storage {ns}:temp _sv.p.name",
		f"data modify storage {flat}.i set from storage {ns}:temp _sv.i",
	]
	prepare += [
		f"execute store result storage {flat}.{stat.key} int {stat.scale} run data get storage {flat}.{stat.key}"
		for stat in mode.stats if stat.scale != 1
	]
	prepare += [
		f"execute store result score #st_t {ns}.data run data get storage {flat}.time",
		f"scoreboard players operation #st_t {ns}.data /= #60 {ns}.data",
		f"scoreboard players operation #st_n {ns}.data = #st_t {ns}.data",
		f"execute store result storage {flat}.time_h int 1 run scoreboard players operation #st_n {ns}.data /= #60 {ns}.data",
		f"execute store result storage {flat}.time_m int 1 run scoreboard players operation #st_t {ns}.data %= #60 {ns}.data",
	]
	for ratio in RATIOS[mode.key]:
		prepare += [
			f"execute store result score #st_n {ns}.data run data get storage {flat}.{ratio.numerator} {ratio.scale}",
			f"execute store result score #st_d {ns}.data run data get storage {flat}.{ratio.denominator}",
			f"execute if score #st_d {ns}.data matches 0 run scoreboard players set #st_d {ns}.data 1",
			f"scoreboard players operation #st_n {ns}.data /= #st_d {ns}.data",
			f"scoreboard players operation #st_d {ns}.data = #st_n {ns}.data",
			f"execute store result storage {flat}.{ratio.field}_i int 1 run scoreboard players operation #st_n {ns}.data /= #10 {ns}.data",
			f"execute store result storage {flat}.{ratio.field}_d int 1 run scoreboard players operation #st_d {ns}.data %= #10 {ns}.data",
		]
	if mode is MULTIPLAYER:
		prepare += [
			f"data modify storage {flat}.{gamemode}_{key} set from storage {ns}:temp _sv.p.mp.modes.{gamemode}.{key}"
			for gamemode in GAMEMODES for key in ("games", "wins")
		]

	## The values made of several numbers.
	texts: dict[str, str] = {"time": "$(time_h)h $(time_m)m"}
	texts |= {ratio.field: f"$({ratio.field}_i).$({ratio.field}_d){ratio.suffix}" for ratio in RATIOS[mode.key]}
	labels: dict[str, str] = {stat.key: stat.label for stat in mode.stats} | {ratio.field: ratio.label for ratio in RATIOS[mode.key]}
	if mode is MULTIPLAYER:
		texts |= {gamemode: f"$({gamemode}_wins) / $({gamemode}_games)" for gamemode in GAMEMODES}
		labels |= GAMEMODE_NAMES

	def cell(entry: str) -> str:
		if entry in labels:
			return stat_cell(labels[entry], entry, texts.get(entry, ""))
		return title_cell(entry) if entry else blank(COLUMN_WIDTH)

	write_versioned_function(f"stats/menu/{mode.key}_texts", "\n".join(f'$data modify storage {flat}.{key} set value "{text}"' for key, text in texts.items()))
	write_versioned_function(f"stats/menu/{mode.key}", "\n".join((
		*prepare,
		f"function {base}/{mode.key}_texts with storage {flat}",
		*(f'function {base}/dots {{key:"{key}"}}' for column in COLUMNS[mode.key] for key in column if key in labels),
		f"function {base}/{mode.key}_dialog with storage {flat}",
	)))
	rows: list[str] = [f"{cell(left)},{blank(GUTTER)},{cell(right)}" for left, right in zip_longest(*COLUMNS[mode.key], fillvalue="")]
	body: str = ',"\\n",'.join(rows)

	# The tabs sit in the body, above the stats: a dialog draws its buttons below its body, where they would move with each tab's length.
	trigger: str = f"/trigger {ns}.player.config set"
	tabs: str = ',"  ",'.join([
		*(Dialogs.btn(other.label, f"{trigger} $(trigger_{other.key})", "gold" if other is mode else "gray", action="run_command") for other in MODES),
		Dialogs.btn("Players", f"{trigger} {TRIG_PLAYERS_PAGE_BASE}", "yellow", action="run_command"),
		Dialogs.btn("Settings", f"{trigger} 1", "aqua", action="run_command"),
	])
	write_versioned_function(f"stats/menu/{mode.key}_dialog", f"""
$scoreboard players set #st_t {ns}.data $(i)
scoreboard players operation #st_t {ns}.data *= #{STAT_PAGES} {ns}.data
scoreboard players add #st_t {ns}.data {TRIG_PLAYER_STATS_BASE - 1}
{chr(10).join(f"execute store result storage {ns}:temp _sv.t.trigger_{other.key} int 1 run scoreboard players add #st_t {ns}.data 1" for other in MODES)}
$data modify storage {ns}:temp dialog set value {{type:"minecraft:notice",title:["",{{text:"$(name)",color:"gold",bold:true}},{{text:" - {mode.label}",color:"yellow"}}],body:[{{type:"minecraft:plain_message",width:400,contents:["",{body}]}}],pause:false,after_action:"none",action:{Dialogs.close_done_snbt()}}}
function {base}/{mode.key}_tabs with storage {ns}:temp _sv.t
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")
	write_versioned_function(f"stats/menu/{mode.key}_tabs", f"""
$data modify storage {ns}:temp dialog.body prepend value {{type:"minecraft:plain_message",width:300,contents:["",{tabs}]}}
""")


def stat_cell(label: str, key: str, text: str) -> str:
	""" SNBT of a stat as wide as its column: its label, dots, and its value against the right side.

	Args:
		text: What the macro makes the value of, empty for a plain number: a space or a dot takes less room than a digit.
	"""
	saved: int = sum(DIGIT - text_width(char) for char in re.sub(r"\$\(\w+\)", "", text))
	gap: int = COLUMN_WIDTH - text_width(f"{label}  ") - DIGIT * VALUE_DIGITS + saved
	return f'{{text:"{label}",color:"gray"}},{blank(text_width(" ") + gap % 2)},{{text:"{"." * (gap // 2)}$({key}_pad) ",color:"dark_gray"}},"$({key})"'


def title_cell(title: str) -> str:
	icon, name = title.split(" ", 1)
	return f'"{icon} ",{{text:"{name}",color:"gold",bold:true}},{blank(COLUMN_WIDTH - text_width(f"{icon} ") - text_width(name, bold=True))}'


def write_players_page(ns: str, version: str) -> None:
	""" Write the known players list, most time played first, for viewing stats (trigger) and for the admin reset (function). """
	base: str = f"{ns}:v{version}/stats/menu"
	actions: dict[str, tuple[str, str]] = {
		"view": (f"/trigger {ns}.player.config set $(trigger)", f"/trigger {ns}.player.config set $(page_trigger)"),
		"reset": (f"/function {ns}:v{version}/stats/admin/reset {{i:$(i)}}", f"/function {ns}:v{version}/stats/admin/players {{page:$(page)}}"),
	}

	write_versioned_function("stats/menu/players_page", f"""
scoreboard players operation #st_page {ns}.data = @s {ns}.player.config
scoreboard players remove #st_page {ns}.data {TRIG_PLAYERS_PAGE_BASE}
function {base}/players_list {{kind:"view",title:"Players"}}
""")
	write_versioned_function("stats/admin/players", f"""
$scoreboard players set #st_page {ns}.data $(page)
function {base}/players_list {{kind:"reset",title:"Reset Player Stats"}}
""")

	## #st_page is the page; a page past the end shows no players and a Previous button.
	write_versioned_function("stats/menu/players_list", f"""
execute as @a[scores={{{ns}.st.index=0..}}] run function {base}/refresh_listed

scoreboard players operation #st_first {ns}.data = #st_page {ns}.data
scoreboard players operation #st_first {ns}.data *= #{PAGE_SIZE} {ns}.data
scoreboard players operation #st_end {ns}.data = #st_first {ns}.data
scoreboard players add #st_end {ns}.data {PAGE_SIZE}
execute store result score #st_total {ns}.data run data get storage {ns}:stats leaderboards.time

scoreboard players set #st_i {ns}.data 0
scoreboard players operation #st_count {ns}.data = #st_end {ns}.data
scoreboard players operation #st_count {ns}.data < #st_total {ns}.data
scoreboard players operation #st_count {ns}.data -= #st_first {ns}.data
scoreboard players operation #st_rows {ns}.data = #st_count {ns}.data
scoreboard players operation #st_rows {ns}.data /= #{PAGE_COLUMNS} {ns}.data
scoreboard players operation #st_grid {ns}.data = #st_rows {ns}.data
scoreboard players operation #st_grid {ns}.data *= #{PAGE_COLUMNS} {ns}.data

data modify storage {ns}:temp _sp set value {{}}
$data modify storage {ns}:temp _sp.kind set value "$(kind)"
execute store result storage {ns}:temp _sp.total int 1 run scoreboard players get #st_total {ns}.data
$data modify storage {ns}:temp dialog set value {{type:"minecraft:multi_action",title:["","👥 ",{{text:"$(title)",color:"gold",bold:true}}],body:[],actions:[],columns:{PAGE_COLUMNS},pause:false,after_action:"none",exit_action:{Dialogs.close_done_snbt()}}}
function {base}/players_body with storage {ns}:temp _sp
function {base}/players_next

execute store result storage {ns}:temp _sp.page int 1 run scoreboard players remove #st_page {ns}.data 1
execute store result storage {ns}:temp _sp.page_trigger int 1 run scoreboard players add #st_page {ns}.data {TRIG_PLAYERS_PAGE_BASE}
$execute if score #st_page {ns}.data matches {TRIG_PLAYERS_PAGE_BASE}.. run function {base}/players_prev_$(kind) with storage {ns}:temp _sp
execute store result storage {ns}:temp _sp.page int 1 run scoreboard players remove #st_page {ns}.data {TRIG_PLAYERS_PAGE_BASE - 2}
execute store result storage {ns}:temp _sp.page_trigger int 1 run scoreboard players add #st_page {ns}.data {TRIG_PLAYERS_PAGE_BASE}
$execute if score #st_end {ns}.data < #st_total {ns}.data run function {base}/players_more_$(kind) with storage {ns}:temp _sp
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")
	write_versioned_function("stats/menu/refresh_listed", f"""
function {base}/refresh_self
function {ns}:v{version}/stats/board/time with storage {ns}:temp _st_one
""")
	write_versioned_function("stats/menu/players_body", f"""
$data modify storage {ns}:temp dialog.body append value {{type:"minecraft:plain_message",contents:["",{{text:"Known players",color:"gray"}},": ",{{text:"$(total)",color:"white"}}]}}
data modify storage {ns}:temp dialog.body append value {{type:"minecraft:plain_message",width:400,contents:["",{{text:"Most time played first",color:"gray"}},"    ⚔ ",{{text:"Multiplayer level",color:"gold"}},"    🧟 ",{{text:"Zombies level",color:"green"}}]}}
""")

	## The dialog fills its grid row by row and centers a last row that is not full: the ranks go down each column, and that row holds the last ones.
	write_versioned_function("stats/menu/players_next", f"""
execute if score #st_i {ns}.data >= #st_count {ns}.data run return 0

scoreboard players operation #st_t {ns}.data = #st_i {ns}.data
execute if score #st_i {ns}.data < #st_grid {ns}.data run function {base}/players_down_column
execute store result storage {ns}:temp _sp.rank int 1 run scoreboard players operation #st_t {ns}.data += #st_first {ns}.data
function {base}/players_uuid with storage {ns}:temp _sp

scoreboard players add #st_i {ns}.data 1
function {base}/players_next
""")
	write_versioned_function("stats/menu/players_down_column", f"""
scoreboard players operation #st_n {ns}.data = #st_i {ns}.data
scoreboard players operation #st_n {ns}.data /= #{PAGE_COLUMNS} {ns}.data
scoreboard players operation #st_t {ns}.data %= #{PAGE_COLUMNS} {ns}.data
scoreboard players operation #st_t {ns}.data *= #st_rows {ns}.data
scoreboard players operation #st_t {ns}.data += #st_n {ns}.data
""")
	write_versioned_function("stats/menu/players_uuid", f"""
$data modify storage {ns}:temp _sp.uuid set from storage {ns}:stats leaderboards.time[$(rank)].uuid
$execute store result score #st_t {ns}.data run data get storage {ns}:stats leaderboards.time[$(rank)].value
scoreboard players operation #st_t {ns}.data /= #60 {ns}.data
scoreboard players operation #st_n {ns}.data = #st_t {ns}.data
execute store result storage {ns}:temp _sp.hours int 1 run scoreboard players operation #st_n {ns}.data /= #60 {ns}.data
execute store result storage {ns}:temp _sp.minutes int 1 run scoreboard players operation #st_t {ns}.data %= #60 {ns}.data
function {base}/players_name with storage {ns}:temp _sp
""")
	write_versioned_function("stats/menu/players_name", f"""
$data modify storage {ns}:temp _sp.name set from storage {ns}:stats players."$(uuid)".name
$data modify storage {ns}:temp _sp.mp set from storage {ns}:stats players."$(uuid)".level.mp
$data modify storage {ns}:temp _sp.zb set from storage {ns}:stats players."$(uuid)".level.zb
function {base}/players_index with storage {ns}:temp _sp
""")
	## The known index of a player outlives their place in the list, so it is what a button sends.
	write_versioned_function("stats/menu/players_index", f"""
$execute store result storage {ns}:temp _sp.i int 1 store result score #st_t {ns}.data run scoreboard players get $(name) {ns}.st.index
scoreboard players operation #st_t {ns}.data *= #{STAT_PAGES} {ns}.data
execute store result storage {ns}:temp _sp.trigger int 1 run scoreboard players add #st_t {ns}.data {TRIG_PLAYER_STATS_BASE}
$function {base}/players_button_$(kind) with storage {ns}:temp _sp
""")
	label: str = '{text:"$(name)",color:"yellow"},"  ⚔",{text:"$(mp)",color:"gold"}," 🧟",{text:"$(zb)",color:"green"}'
	tooltip: str = '{text:"Time played",color:"gray"},": ",{text:"$(hours)h $(minutes)m",color:"white"}'
	for kind, (button, page) in actions.items():
		write_versioned_function(f"stats/menu/players_button_{kind}", f'$data modify storage {ns}:temp dialog.actions append value {{width:156,label:["",{label}],tooltip:["",{tooltip}],action:{{type:"run_command",command:"{button}"}}}}')
		# On the line above the player buttons, which the last page has fewer of.
		write_versioned_function(f"stats/menu/players_prev_{kind}", f'$data modify storage {ns}:temp dialog.body[0].contents append value ["  ",{Dialogs.btn("Previous page", page, "aqua", action="run_command")}]')
		write_versioned_function(f"stats/menu/players_more_{kind}", f'$data modify storage {ns}:temp dialog.body[0].contents append value ["  ",{Dialogs.btn("Next page", page, "aqua", action="run_command")}]')

