""" The two loadout lists, the Marketplace of public ones and the player's own, each with its tabs. """
# Imports
from dataclasses import dataclass

from stewbeet import Mem, write_versioned_function

from .....config.catalogs import (
	PICK10_TOTAL,
	TRIG_EDITOR_START,
	TRIG_MANAGE_BASE,
	TRIG_MARKETPLACE_ALL,
	TRIG_MARKETPLACE_FAV_ONLY,
	TRIG_MARKETPLACE_LIKES,
	TRIG_MY_LOADOUTS,
	TRIG_MY_LOADOUTS_FAV_ONLY,
)
from ....helpers.dialogs import Dialogs
from ....helpers.pictures import picture_cell
from ....helpers.table import at_left, blank, text_width
from .shared import DISPLAY_DEFAULTS, id4_lines, loadout_trigger

# Constants
NAME_WIDTH: int = text_width(" Mosin-Nagant + Glock 17")
""" Pixels the longest names take, or nearly. """

# Classes
@dataclass(frozen=True)
class Tab:
	""" One way of listing loadouts. """
	function: str
	""" Path under `multiplayer/`. """
	label: str
	trigger: int
	favorites_only: bool = False
	most_liked_first: bool = False


# Constants
MARKETPLACE: list[Tab] = [
	Tab(function="marketplace/browse", label="All", trigger=TRIG_MARKETPLACE_ALL),
	Tab(function="marketplace/browse_fav_only", label="Favorites", trigger=TRIG_MARKETPLACE_FAV_ONLY, favorites_only=True),
	Tab(function="marketplace/browse_likes", label="Best liked", trigger=TRIG_MARKETPLACE_LIKES, most_liked_first=True),
]
MY_LOADOUTS: list[Tab] = [
	Tab(function="my_loadouts/browse", label="All", trigger=TRIG_MY_LOADOUTS),
	Tab(function="my_loadouts/browse_fav_only", label="Favorites", trigger=TRIG_MY_LOADOUTS_FAV_ONLY, favorites_only=True),
]


# Functions
def write_loadout_lists() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	fn: str = f"{ns}:v{version}/multiplayer/custom"

	for title, tabs, own in (("Marketplace", MARKETPLACE, False), ("My Loadouts", MY_LOADOUTS, True)):
		for tab in tabs:
			write_versioned_function(f"multiplayer/{tab.function}", f"""
data modify storage {ns}:temp dialog set value {list_dialog(title, tabs, tab)}
scoreboard players set #list_own {ns}.data {int(own)}
scoreboard players set #list_favorites {ns}.data {int(tab.favorites_only)}
function {fn}/list_rows

{f"function {fn}/most_liked_first" if tab.most_liked_first else f"data modify storage {ns}:temp dialog.actions append from storage {ns}:temp _rows[{{favorite:1b}}]"}
data modify storage {ns}:temp dialog.actions append from storage {ns}:temp _rows[{{favorite:0b}}]
execute unless data storage {ns}:temp dialog.actions[0] run data modify storage {ns}:temp dialog.actions append value {empty_button()}
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")

	## Run as the player: every loadout of the list as a button in _rows, which also tells its likes and whether it is a favorite.
	write_versioned_function("multiplayer/custom/list_rows", f"""
data modify storage {ns}:temp _rows set value []
execute store result storage {ns}:temp _target.pid int 1 run scoreboard players get @s {ns}.mp.pid
data modify storage {ns}:temp _iter set from storage {ns}:multiplayer custom_loadouts
execute if data storage {ns}:temp _iter[0] run function {fn}/list_iter
""")
	write_versioned_function("multiplayer/custom/list_iter", f"""
data modify storage {ns}:temp _card set value {DISPLAY_DEFAULTS}
data modify storage {ns}:temp _card merge from storage {ns}:temp _iter[0]
data remove storage {ns}:temp _iter[0]
function {fn}/list_row
execute if data storage {ns}:temp _iter[0] run function {fn}/list_iter
""")
	write_versioned_function("multiplayer/custom/list_row", f"""
execute store result score #entry_owner {ns}.data run data get storage {ns}:temp _card.owner_pid
execute if score #list_own {ns}.data matches 1 unless score #entry_owner {ns}.data = @s {ns}.mp.pid run return 0
execute if score #list_own {ns}.data matches 0 unless data storage {ns}:temp _card{{public:1b}} run return 0
data modify storage {ns}:temp _target.id set from storage {ns}:temp _card.id
function {fn}/read_reactions with storage {ns}:temp _target
execute if score #list_favorites {ns}.data matches 1 if score #is_fav {ns}.data matches 0 run return 0

{id4_lines("_card")}
function {fn}/list_button with storage {ns}:temp _card
execute if score #is_fav {ns}.data matches 1 run data modify storage {ns}:temp _rows[-1] merge value {{favorite:1b}}
execute if score #is_fav {ns}.data matches 1 run data modify storage {ns}:temp _rows[-1].label[-2] set value " ⭐"
execute unless data storage {ns}:temp _card{{public:1b}} run data modify storage {ns}:temp _rows[-1].label[-1] set value " 🔒"
""")

	## The label ends on a blank for each of the two marks.
	mark: str = blank(text_width(" ⭐"))
	button: str = Dialogs.trigger_btn(
		f'["",{picture_cell("$(main_gun)")},{at_left('" $(name)"', NAME_WIDTH)},{mark},{mark}]',
		f'["",{{text:"by $(owner_name)",color:"aqua"}},"\\n",{{text:"$(points_used)/{PICK10_TOTAL} points",color:"gold"}},{{text:"   ♥ $(likes)",color:"red"}},{{text:"   ⭐ $(favorites_count)",color:"yellow"}},"\\n",{{text:"Click to open",color:"gray"}}]',
		loadout_trigger(TRIG_MANAGE_BASE),
	)
	write_versioned_function("multiplayer/custom/list_button", f"""
$data modify storage {ns}:temp _rows append value {button.removesuffix("}")},width:230,favorite:0b,likes:$(likes)}}
""")

	## Moves the rows to the dialog by likes, from the highest count down to one: the caller adds the others.
	write_versioned_function("multiplayer/custom/most_liked_first", f"""
data modify storage {ns}:temp _rows[].favorite set value 0b
scoreboard players set #most_likes {ns}.data 0
data modify storage {ns}:temp _likes set value []
data modify storage {ns}:temp _likes append from storage {ns}:temp _rows[].likes
execute if data storage {ns}:temp _likes[0] run function {fn}/read_most_likes
execute if score #most_likes {ns}.data matches 1.. run function {fn}/next_most_liked
""")
	write_versioned_function("multiplayer/custom/read_most_likes", f"""
execute store result score #likes {ns}.data run data get storage {ns}:temp _likes[0]
scoreboard players operation #most_likes {ns}.data > #likes {ns}.data
data remove storage {ns}:temp _likes[0]
execute if data storage {ns}:temp _likes[0] run function {fn}/read_most_likes
""")
	write_versioned_function("multiplayer/custom/next_most_liked", f"""
execute store result storage {ns}:temp _sort.likes int 1 run scoreboard players get #most_likes {ns}.data
function {fn}/take_liked with storage {ns}:temp _sort
scoreboard players remove #most_likes {ns}.data 1
execute if score #most_likes {ns}.data matches 1.. run function {fn}/next_most_liked
""")
	write_versioned_function("multiplayer/custom/take_liked", f"""
$data modify storage {ns}:temp dialog.actions append from storage {ns}:temp _rows[{{likes:$(likes)}}]
$data remove storage {ns}:temp _rows[{{likes:$(likes)}}]
""")


def list_dialog(title: str, tabs: list[Tab], current: Tab) -> str:
	""" SNBT of a list before its rows: the tabs, and the way to create a loadout, sit above them. """
	trigger: str = f"/trigger {Mem.ctx.project_id}.player.config set"
	links: str = ',"  ",'.join([
		*(Dialogs.btn(tab.label, f"{trigger} {tab.trigger}", "gold" if tab is current else "gray", action="run_command") for tab in tabs),
		Dialogs.btn("+ Create", f"{trigger} {TRIG_EDITOR_START}", "green", action="run_command"),
	])
	return (
		f'{{type:"minecraft:multi_action",title:{{text:"{title}",color:"gold",bold:true}},body:[{{type:"minecraft:plain_message",width:300,contents:["",{links}]}}],'
		f'actions:[],columns:2,pause:false,after_action:"none",exit_action:{Dialogs.trigger_btn('{text:"Back"}', '{text:"Back to the classes"}', 4)}}}'
	)


def empty_button() -> str:
	""" SNBT of the only button of an empty list, as a dialog needs one. """
	return Dialogs.trigger_btn('{text:"+ Create a loadout",color:"green"}', '{text:"No loadout here yet"}', TRIG_EDITOR_START)

