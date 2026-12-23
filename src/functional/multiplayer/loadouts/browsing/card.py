""" The page of one loadout: what it holds, and what the player may do with it. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import (
	PERKS,
	PICK10_TOTAL,
	TRIG_DELETE_BASE,
	TRIG_EDIT_BASE,
	TRIG_FAVORITE_BASE,
	TRIG_LIKE_BASE,
	TRIG_MANAGE_BASE,
	TRIG_MARKETPLACE,
	TRIG_MY_LOADOUTS,
	TRIG_SELECT_BASE,
	TRIG_SET_DEFAULT_BASE,
	TRIG_TOGGLE_VIS_BASE,
)
from ....helpers.dialogs import Dialogs
from ....helpers.pictures import GRENADE_CELL, GUN_CELL, PICTURES, picture_cell
from ....helpers.table import at_left, blank, text_width
from ..actions.target import target_lines
from .shared import DISPLAY_DEFAULTS, id4_lines, loadout_trigger

# Constants
TEXT_WIDTH: int = 170
""" Pixels a gun with its scope and camo takes at most, or nearly. """

# Functions
def write_loadout_card() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	fn: str = f"{ns}:v{version}/multiplayer/custom"

	write_versioned_function("multiplayer/custom/open", f"""
{target_lines(TRIG_MANAGE_BASE, own=False)}
function {fn}/card
""")

	## Run as the player, with the loadout in _target (see custom/target), read again since an action may just have changed it.
	details: str = f"{ns}:temp dialog.body[0].contents"
	perk_lines: str = "\n".join(
		f'execute if data storage {ns}:temp _card{{perks:["{perk.perk_id}"]}} run '
		f'data modify storage {details} append value ["\\n",{card_line('"⭐"', text_width("⭐"), f'{{text:"{perk.display_name}",color:"light_purple"}}')}]'
		for perk in PERKS
	)
	write_versioned_function("multiplayer/custom/card", f"""
function {fn}/find with storage {ns}:temp _target
execute unless data storage {ns}:temp _loadout run return fail
data modify storage {ns}:temp _card set value {DISPLAY_DEFAULTS}
data modify storage {ns}:temp _card merge from storage {ns}:temp _loadout
{id4_lines("_card")}
function {fn}/read_reactions with storage {ns}:temp _target
execute store result score #entry_owner {ns}.data run data get storage {ns}:temp _card.owner_pid

function {fn}/card_base with storage {ns}:temp _card
execute if data storage {ns}:temp _card.perks[0] run data modify storage {details} append value "\\n"
{perk_lines}

execute if score #entry_owner {ns}.data = @s {ns}.mp.pid run function {fn}/card_own_buttons with storage {ns}:temp _card
execute unless score #entry_owner {ns}.data = @s {ns}.mp.pid run function {fn}/card_buttons with storage {ns}:temp _card
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")

	## Sets #is_fav and #is_liked for the player and the loadout of _target.
	write_versioned_function("multiplayer/custom/read_reactions", f"""
$execute store success score #is_fav {ns}.data if data storage {ns}:multiplayer player_data[{{pid:$(pid)}}].favorites[{{id:$(id)}}]
$execute store success score #is_liked {ns}.data if data storage {ns}:multiplayer player_data[{{pid:$(pid)}}].liked[{{id:$(id)}}]
""")

	def gun_line(slot: str, magazines: str) -> str:
		return card_line(picture_cell(f"$({slot}_gun)"), GUN_CELL, f'{{text:"$({slot}_gun_display)"}},{{text:"  x$({magazines}_mag_count)",color:"gray"}}')

	def grenade_line(slot: int) -> str:
		return card_line(picture_cell(f"$(equip_slot{slot})"), GRENADE_CELL, f'{{text:"$(equip_slot{slot}_name)"}}')
	stats: str = (
		f'{{text:"$(points_used)/{PICK10_TOTAL} points",color:"gold"}},{{text:"   ♥ $(likes)",color:"red"}},'
		'{text:"   ⭐ $(favorites_count)",color:"yellow"},{text:"   by $(owner_name)",color:"aqua"}'
	)
	write_versioned_function("multiplayer/custom/card_base", f"""
$data modify storage {ns}:temp dialog set value {{type:"minecraft:multi_action",title:{{text:"$(name)",color:"gold",bold:true}},body:[{{type:"minecraft:plain_message",width:400,contents:["",{gun_line("main", "primary")}]}},{{type:"minecraft:plain_message",width:320,contents:["",{stats}]}}],actions:[],columns:2,pause:false,after_action:"none",exit_action:{Dialogs.trigger_btn('{text:"Back"}', '{text:"Back to the list"}', TRIG_MARKETPLACE)}}}
$execute unless data storage {ns}:temp _card{{secondary_gun:""}} run data modify storage {details} append value ["\\n\\n",{gun_line("secondary", "secondary")}]
$execute unless data storage {ns}:temp _card{{equip_slot1:""}} run data modify storage {details} append value ["\\n\\n",{grenade_line(1)}]
$execute unless data storage {ns}:temp _card{{equip_slot2:""}} run data modify storage {details} append value ["\\n\\n",{grenade_line(2)}]
""")

	def button(label: str, tooltip: str, base: int, guard: str = "") -> str:
		""" A line adding one button of the page, only under `guard` when there is one. """
		execute: str = f"execute {guard} run " if guard else ""
		value: str = Dialogs.trigger_btn(label, tooltip, loadout_trigger(base))
		return f"${execute}data modify storage {ns}:temp dialog.actions append value {value}"

	use: str = button('["","▶ ",{text:"Use this loadout",color:"green",bold:true}]', '{text:"Given at your next spawn"}', TRIG_SELECT_BASE)
	favorite: str = "\n".join((
		button('["","⭐ ",{text:"Favorite",color:"gold"}]', '{text:"Click to take it out of your favorites"}', TRIG_FAVORITE_BASE, guard=f"if score #is_fav {ns}.data matches 1"),
		button('{text:"Add to favorites"}', '{text:"Your favorites come first in the lists"}', TRIG_FAVORITE_BASE, guard=f"if score #is_fav {ns}.data matches 0"),
	))
	write_versioned_function("multiplayer/custom/card_buttons", f"""
{use}
{favorite}
{button('["",{text:"♥ Liked",color:"red"}]', '{text:"Click to take your like back"}', TRIG_LIKE_BASE, guard=f"if score #is_liked {ns}.data matches 1")}
{button('{text:"Like"}', '{text:"Tell its author you like it"}', TRIG_LIKE_BASE, guard=f"if score #is_liked {ns}.data matches 0")}
""")

	# Deleting asks first: the question replaces the page, and its No button reopens it.
	keep: str = Dialogs.trigger_btn('{text:"Keep it"}', '{text:"Back to the loadout"}', loadout_trigger(TRIG_MANAGE_BASE))
	delete: str = Dialogs.trigger_btn('{text:"Delete",color:"red"}', '{text:"This cannot be undone"}', loadout_trigger(TRIG_DELETE_BASE))
	question: str = (
		'{type:"minecraft:confirmation",title:{text:"Delete this loadout?",color:"red",bold:true},'
		f'body:{{type:"minecraft:plain_message",contents:["",{PICTURES.component("$(main_gun)")},{{text:"  $(name)"}}]}},pause:false,after_action:"none",yes:{delete},no:{keep}}}'
	)
	write_versioned_function("multiplayer/custom/card_own_buttons", f"""
data modify storage {ns}:temp dialog.exit_action.action.command set value "/trigger {ns}.player.config set {TRIG_MY_LOADOUTS}"
{use}
{button('["","✏ ",{text:"Edit",color:"yellow"}]', '{text:"Opens the editor, and saving overwrites this loadout"}', TRIG_EDIT_BASE)}
{button('["","🌍 ",{text:"Public",color:"green"}]', '{text:"Everyone can use it. Click to make it private"}', TRIG_TOGGLE_VIS_BASE, guard=f"if data storage {ns}:temp _card{{public:1b}}")}
{button('["","🔒 ",{text:"Private",color:"yellow"}]', '{text:"Only you can use it. Click to make it public"}', TRIG_TOGGLE_VIS_BASE, guard=f"unless data storage {ns}:temp _card{{public:1b}}")}
{button('["","✅ ",{text:"Default loadout",color:"gold"}]', '{text:"Given when a game starts and you picked no class. Click to stop"}', TRIG_SET_DEFAULT_BASE, guard=f"if score @s {ns}.mp.default = #loadout_id {ns}.data")}
{button('{text:"Set as default"}', '{text:"Given when a game starts and you picked no class"}', TRIG_SET_DEFAULT_BASE, guard=f"unless score @s {ns}.mp.default = #loadout_id {ns}.data")}
{favorite}
$data modify storage {ns}:temp dialog.actions append value {{label:["","🗑 ",{{text:"Delete",color:"red"}}],tooltip:{{text:"Asks you first"}},action:{{type:"minecraft:show_dialog",dialog:{question}}}}}
""")


def card_line(icon: str, icon_width: int, text: str) -> str:
	""" SNBT of a line of the table: its icon in the middle of the first column, its text in the second one. """
	free: int = GUN_CELL - icon_width
	return f"{blank(free // 2)},{icon},{blank(free - free // 2 + 10)},{at_left(text, TEXT_WIDTH)}"

