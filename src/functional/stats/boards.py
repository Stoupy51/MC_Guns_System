""" Leaderboards in `mgs:stats leaderboards`: kept sorted by insertion, shown in dialogs and in holograms a repeat command block summons.

The level boards hold `{uuid, value}` entries, sorted by banked XP, which orders players as their levels do; names and levels are resolved when a board is shown.
A map board holds the best game of each group, `{value, players, uuids, members}`, the group being the players still in the game when it ended.
"""
# Imports
from stewbeet import Mem, write_function, write_load_file, write_versioned_function

from ...config.catalogs import TRIG_LB_MI_MAP_BASE, TRIG_LB_ZB_MAP_BASE, TRIG_LEADERBOARDS
from ..helpers import MGS_TAG
from ..helpers.dialogs import Dialogs
from ..helpers.table import at_left, at_right, backwards, blank
from .catalog import MISSIONS, MODES, ZOMBIES

# Constants
TOP: int = 10
""" Rows shown by a board. """
GROUP_RECORDS: int = 100
""" Groups kept by a map board, the rest falling off its end. """
MAP_FILTERS: int = 17
""" One trigger per map for all groups together and one per team size. """
HOLOGRAM_RANGE: int = 24
""" Blocks within which a player makes a hologram appear. """


# Functions
def write_boards() -> None:
	""" Write the insertion, the updates, the rendering, the dialogs, the holograms and the admin reset. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	write_insertion(ns, version)
	write_group_cleanup(ns, version)
	write_updates(ns, version)
	write_render(ns, version)
	write_board_dialogs(ns, version)
	write_holograms(ns, version)
	write_board_admin(ns, version)


def write_insertion(ns: str, version: str) -> None:
	""" Write `stats/board/insert`: keep the better of the holder's entries, at its sorted place, and leave the rank in #lb_k. """
	base: str = f"{ns}:v{version}/stats/board"

	## Macro {path, match, value}, with #lb_desc 1 for higher first and the new entry in `{ns}:temp _lb.entry`. Fails when the old entry was as good.
	# `match` is what only the holder's entry contains: a player's uuid, or the players of a group, which NBT compares in any order.
	write_versioned_function("stats/board/insert", f"""
$scoreboard players set #lb_new {ns}.data $(value)
$execute store success score #lb_has {ns}.data store result score #lb_old {ns}.data run data get storage {ns}:stats leaderboards.$(path)[$(match)].value
execute if score #lb_has {ns}.data matches 1 if score #lb_desc {ns}.data matches 1 if score #lb_old {ns}.data >= #lb_new {ns}.data run return fail
execute if score #lb_has {ns}.data matches 1 if score #lb_desc {ns}.data matches 0 if score #lb_old {ns}.data <= #lb_new {ns}.data run return fail

$data remove storage {ns}:stats leaderboards.$(path)[$(match)]
$execute unless data storage {ns}:stats leaderboards.$(path) run data modify storage {ns}:stats leaderboards.$(path) set value []
$data modify storage {ns}:temp _lb_walk set from storage {ns}:stats leaderboards.$(path)
scoreboard players set #lb_k {ns}.data 0
function {base}/walk
execute store result storage {ns}:temp _lb.k int 1 run scoreboard players get #lb_k {ns}.data
function {base}/insert_at with storage {ns}:temp _lb
scoreboard players add #lb_k {ns}.data 1
return 1
""")
	## Equal values stay ahead of the newcomer.
	write_versioned_function("stats/board/walk", f"""
execute unless data storage {ns}:temp _lb_walk[0] run return 0
execute store result score #lb_v {ns}.data run data get storage {ns}:temp _lb_walk[0].value
execute if score #lb_desc {ns}.data matches 1 if score #lb_v {ns}.data < #lb_new {ns}.data run return 0
execute if score #lb_desc {ns}.data matches 0 if score #lb_v {ns}.data > #lb_new {ns}.data run return 0
scoreboard players add #lb_k {ns}.data 1
data remove storage {ns}:temp _lb_walk[0]
function {base}/walk
""")
	write_versioned_function("stats/board/insert_at", f"$data modify storage {ns}:stats leaderboards.$(path) insert $(k) from storage {ns}:temp _lb.entry")


def write_group_cleanup(ns: str, version: str) -> None:
	""" Write `stats/board/groups`, run once per world: a world of 5.5.0 or before holds every Zombies game, and a Missions time per player.

	`best_per_group` is 1b in a world whose Zombies boards alone are grouped.
	"""
	base: str = f"{ns}:v{version}/stats/board"
	write_load_file(f"execute unless data storage {ns}:stats {{best_per_group:2b}} run function {base}/groups")
	write_versioned_function("stats/board/groups", f"""
data modify storage {ns}:stats best_per_group set value 2b
data modify storage {ns}:temp _lb_maps set value []
data modify storage {ns}:temp _lb_maps append from storage {ns}:maps zombies[]
data modify storage {ns}:temp _lb_maps append from storage {ns}:maps missions[]
function {base}/groups_next
""")

	boards: str = "\n".join(
		f"""$function {base}/groups_board {{path:'zb_map."$(id)"."{bucket}"'}}""" for bucket in ("all", *range(1, MAP_FILTERS))
	)
	write_versioned_function("stats/board/groups_map", f"""
{boards}
$function {base}/groups_times {{id:"$(id)"}}
""")
	write_versioned_function("stats/board/groups_next", f"""
execute unless data storage {ns}:temp _lb_maps[0] run return 0
function {base}/groups_map with storage {ns}:temp _lb_maps[0]
data remove storage {ns}:temp _lb_maps[0]
function {base}/groups_next
""")

	## Macro {path}: the board is filled again from its best game down, each group coming in once.
	write_versioned_function("stats/board/groups_board", f"""
$execute unless data storage {ns}:stats leaderboards.$(path) run return 0
$data modify storage {ns}:temp _lb set value {{path:'$(path)'}}
$data modify storage {ns}:temp _lb_walk set from storage {ns}:stats leaderboards.$(path)
$data modify storage {ns}:stats leaderboards.$(path) set value []
function {base}/groups_game
""")
	write_versioned_function("stats/board/groups_game", f"""
execute unless data storage {ns}:temp _lb_walk[0] run return 0
data modify storage {ns}:temp _lb.match.players set from storage {ns}:temp _lb_walk[0].players
data modify storage {ns}:temp _lb.match.uuids set from storage {ns}:temp _lb_walk[0].uuids
function {base}/groups_keep with storage {ns}:temp _lb
data remove storage {ns}:temp _lb_walk[0]
function {base}/groups_game
""")
	write_versioned_function("stats/board/groups_keep", f"""
$execute unless data storage {ns}:stats leaderboards.$(path)[$(match)] run data modify storage {ns}:stats leaderboards.$(path) append from storage {ns}:temp _lb_walk[0]
""")

	## Macro {id}: players with the same time and the same player count played together. A time whose other players are unknown keeps its one name.
	write_versioned_function("stats/board/groups_times", f"""
$execute unless data storage {ns}:stats leaderboards.mi_map."$(id)"[0].uuid run return 0
$data modify storage {ns}:temp _lb_walk set from storage {ns}:stats leaderboards.mi_map."$(id)"
$data modify storage {ns}:stats leaderboards.mi_map."$(id)" set value []
$function {base}/groups_time {{id:"$(id)"}}
""")
	write_versioned_function("stats/board/groups_time", f"""
execute unless data storage {ns}:temp _lb_walk[0] run return 0
data modify storage {ns}:temp _lb set value {{entry:{{players:1,members:[],uuids:[]}}}}
data modify storage {ns}:temp _lb.entry.value set from storage {ns}:temp _lb_walk[0].value
data modify storage {ns}:temp _lb.entry.players set from storage {ns}:temp _lb_walk[0].players
function {base}/groups_player
function {base}/groups_mates with storage {ns}:temp _lb.entry
$data modify storage {ns}:stats leaderboards.mi_map."$(id)" append from storage {ns}:temp _lb.entry
$function {base}/groups_time {{id:"$(id)"}}
""")
	write_versioned_function("stats/board/groups_player", f"""
data modify storage {ns}:temp _lb_m set value {{name:"?"}}
data modify storage {ns}:temp _lb_m.uuid set from storage {ns}:temp _lb_walk[0].uuid
function {base}/member
data remove storage {ns}:temp _lb_walk[0]
""")
	write_versioned_function("stats/board/groups_mates", f"""
execute unless data storage {ns}:temp _lb_walk[0] run return 0
execute store result score #lb_n {ns}.data run data get storage {ns}:temp _lb.entry.uuids
$execute if score #lb_n {ns}.data matches $(players).. run return 0
data modify storage {ns}:temp _lb_mate set from storage {ns}:temp _lb_walk[0]
$execute unless data storage {ns}:temp _lb_mate{{value:$(value),players:$(players)}} run return 0
function {base}/groups_player
function {base}/groups_mates with storage {ns}:temp _lb.entry
""")


def write_updates(ns: str, version: str) -> None:
	""" Write the update of the level and time boards (login and game ends), the Zombies map boards and the Missions times. """
	base: str = f"{ns}:v{version}/stats/board"

	## Macro {uuid, name}: the banked XP of both sides.
	sides: str = "\n".join(
		f'data modify storage {ns}:temp _lb set value {{path:"level_{side}",entry:{{}}}}\n'
		f"$data modify storage {ns}:temp _lb.match.uuid set value $(uuid)\n"
		f"data modify storage {ns}:temp _lb.entry.uuid set from storage {ns}:temp _lb.match.uuid\n"
		f"$execute store result storage {ns}:temp _lb.value int 1 store result storage {ns}:temp _lb.entry.value int 1 run scoreboard players get $(name) {ns}.{side}.xp_total\n"
		f"function {base}/insert with storage {ns}:temp _lb"
		for side in ("mp", "zb")
	)
	write_versioned_function("stats/board/levels", f"scoreboard players set #lb_desc {ns}.data 1\n{sides}\n$function {base}/time {{uuid:$(uuid)}}")

	## Macro {uuid}: the seconds played in every mode, from the player's snapshot. This board orders the players list, so it holds every known player.
	sums: str = "\n".join(
		f'$execute store result score #lb_v {ns}.data run data get storage {ns}:stats players."$(uuid)".{mode.key}.time\n'
		f"scoreboard players operation #lb_new {ns}.data += #lb_v {ns}.data"
		for mode in MODES
	)
	write_versioned_function("stats/board/time", f"""
scoreboard players set #lb_desc {ns}.data 1
scoreboard players set #lb_new {ns}.data 0
{sums}
data modify storage {ns}:temp _lb set value {{path:"time",entry:{{}}}}
$data modify storage {ns}:temp _lb.match.uuid set value $(uuid)
data modify storage {ns}:temp _lb.entry.uuid set from storage {ns}:temp _lb.match.uuid
execute store result storage {ns}:temp _lb.value int 1 store result storage {ns}:temp _lb.entry.value int 1 run scoreboard players get #lb_new {ns}.data
function {base}/insert with storage {ns}:temp _lb
""")

	## Once per world, for the players known before the board was.
	write_load_file(f"execute unless data storage {ns}:stats leaderboards.time run function {base}/time_all")
	write_versioned_function("stats/board/time_all", f"""
data modify storage {ns}:temp _lb_known set value []
data modify storage {ns}:temp _lb_known append from storage {ns}:stats known[]
function {base}/time_next
""")
	write_versioned_function("stats/board/time_next", f"""
execute unless data storage {ns}:temp _lb_known[0] run return 0
data modify storage {ns}:temp _lb_one.uuid set from storage {ns}:temp _lb_known[0]
function {base}/time with storage {ns}:temp _lb_one
data remove storage {ns}:temp _lb_known[0]
function {base}/time_next
""")

	## Once per finished game, a higher round or a lower time being better: the players still in the game share one record.
	for mode, result, higher_first in ((ZOMBIES, "#final_round", 1), (MISSIONS, "#mi_timer", 0)):
		game: str = f"{base}/{mode.key}_game"
		write_versioned_function(f"stats/board/{mode.key}_game", f"""
execute unless score {result} {ns}.data matches 1.. run return 0

data modify storage {ns}:temp _lb set value {{entry:{{members:[],uuids:[]}},dimension:"minecraft:overworld"}}
data modify storage {ns}:temp _lb.map_id set from storage {ns}:{mode.storage} game.map_id
function {game}_dimension with storage {ns}:temp _lb
function {game}_present with storage {ns}:temp _lb

execute store result score #lb_n {ns}.data run data get storage {ns}:temp _lb.entry.uuids
execute unless score #lb_n {ns}.data matches 1.. run return 0
execute store result storage {ns}:temp _lb.value int 1 store result storage {ns}:temp _lb.entry.value int 1 run scoreboard players get {result} {ns}.data
execute store result storage {ns}:temp _lb.match.players int 1 store result storage {ns}:temp _lb.entry.players int 1 run scoreboard players get #lb_n {ns}.data
data modify storage {ns}:temp _lb.match.uuids set from storage {ns}:temp _lb.entry.uuids
scoreboard players set #lb_desc {ns}.data {higher_first}
execute store result storage {ns}:temp _lb.n int 1 run scoreboard players get #lb_n {ns}.data
function {game}_insert with storage {ns}:temp _lb
""")
		write_versioned_function(f"stats/board/{mode.key}_game_dimension", f"""$data modify storage {ns}:temp _lb.dimension set from storage {ns}:maps {mode.storage}[{{id:"$(map_id)"}}].dimension""")
		## Opting in is permanent, so a player of the roster who is elsewhere, in the lobby or in another mode, is not in the game: only the map's dimension counts.
		write_versioned_function(f"stats/board/{mode.key}_game_present", f"$execute in $(dimension) positioned 0 0 0 as @a[scores={{{mode.in_game}=1}},distance=0..] run function {base}/game_player")

	write_versioned_function("stats/board/game_player", f"""
data modify storage {ns}:temp _lb_m set value {{name:"?"}}
data modify storage {ns}:temp _lb_m.uuid set from entity @s UUID
function {base}/member
""")
	## Adds the player `_lb_m.uuid` to the group of the entry.
	write_versioned_function("stats/board/member", f"""
function {base}/member_name with storage {ns}:temp _lb_m
function {base}/member_add with storage {ns}:temp _lb_m
""")
	write_versioned_function("stats/board/member_name", f'$data modify storage {ns}:temp _lb_m.name set from storage {ns}:stats players."$(uuid)".name')
	write_versioned_function("stats/board/member_add", f"""
$data modify storage {ns}:temp _lb.entry.uuids append value {{u:$(uuid)}}
execute if data storage {ns}:temp _lb.entry.members[0] run data modify storage {ns}:temp _lb.entry.members append value {{text:", ",color:"gray"}}
$data modify storage {ns}:temp _lb.entry.members append value {{text:"$(name)",color:"yellow"}}
""")

	## In the list of all groups, then in the list of its player count.
	write_versioned_function("stats/board/zb_game_insert", f"""
$data modify storage {ns}:temp _lb.path set value 'zb_map."$(map_id)".all'
function {base}/insert with storage {ns}:temp _lb
$data remove storage {ns}:stats leaderboards.zb_map."$(map_id)".all[{GROUP_RECORDS}]

$data modify storage {ns}:temp _lb.path set value 'zb_map."$(map_id)"."$(n)"'
execute store success score #lb_new_best {ns}.data run function {base}/insert with storage {ns}:temp _lb
$data remove storage {ns}:stats leaderboards.zb_map."$(map_id)"."$(n)"[{GROUP_RECORDS}]

execute unless score #lb_new_best {ns}.data matches 1 run return 0
execute if score #lb_k {ns}.data matches {TOP + 1}.. run return 0
data modify storage {ns}:temp _lb_say set value {{}}
data modify storage {ns}:temp _lb_say.value set from storage {ns}:temp _lb.entry.value
data modify storage {ns}:temp _lb_say.players set from storage {ns}:temp _lb.entry.players
execute store result storage {ns}:temp _lb_say.rank int 1 run scoreboard players get #lb_k {ns}.data
function {base}/zb_game_announce with storage {ns}:temp _lb_say
""")

	write_versioned_function("stats/board/mi_game_insert", f"""
$data modify storage {ns}:temp _lb.path set value 'mi_map."$(map_id)"'
function {base}/insert with storage {ns}:temp _lb
$data remove storage {ns}:stats leaderboards.mi_map."$(map_id)"[{GROUP_RECORDS}]
""")

	## Macro {value, players, rank}: to the players of the game.
	write_versioned_function("stats/board/zb_game_announce", f'$tellraw @a[scores={{{ns}.zb.in_game=1..}}] [{MGS_TAG},{{"text":"New record! ","color":"gold","bold":true}},{{"text":"Round $(value), rank #$(rank) of the $(players)P records on this map","color":"yellow"}}]')


def write_render(ns: str, version: str) -> None:
	""" Write `stats/board/render`: the top rows of a board as text components in `{ns}:temp _lb_lines`. """
	base: str = f"{ns}:v{version}/stats/board"
	write_versioned_function("stats/board/render", f"""
data modify storage {ns}:temp _lb_lines set value []
data modify storage {ns}:temp _lb_walk set value []
$data modify storage {ns}:temp _lb_walk append from storage {ns}:stats leaderboards.$(path)
scoreboard players set #lb_k {ns}.data 0
$function {base}/render_next {{kind:"$(kind)"}}
""")
	write_versioned_function("stats/board/render_next", f"""
execute unless data storage {ns}:temp _lb_walk[0] run return 0
execute if score #lb_k {ns}.data matches {TOP}.. run return 0

scoreboard players add #lb_k {ns}.data 1
data modify storage {ns}:temp _lb_row set value {{players:1}}
data modify storage {ns}:temp _lb_row merge from storage {ns}:temp _lb_walk[0]
execute store result storage {ns}:temp _lb_row.rank int 1 run scoreboard players get #lb_k {ns}.data
execute store result score #lb_v {ns}.data run data get storage {ns}:temp _lb_row.value 0.05
execute store result storage {ns}:temp _lb_row.min int 1 run scoreboard players operation #lb_v {ns}.data /= #60 {ns}.data
execute store result score #lb_v {ns}.data run data get storage {ns}:temp _lb_row.value 0.05
execute store result score #lb_s {ns}.data run scoreboard players operation #lb_v {ns}.data %= #60 {ns}.data
data modify storage {ns}:temp _lb_row.pad set value ""
execute if score #lb_s {ns}.data matches ..9 run data modify storage {ns}:temp _lb_row.pad set value "0"
execute store result storage {ns}:temp _lb_row.sec int 1 run scoreboard players get #lb_s {ns}.data
execute if data storage {ns}:temp _lb_row.uuid run function {base}/row_player with storage {ns}:temp _lb_row
$execute if score #lb_wall {ns}.data matches 1 run function {base}/wall_$(kind) with storage {ns}:temp _lb_row
$execute unless score #lb_wall {ns}.data matches 1 run function {base}/row_$(kind) with storage {ns}:temp _lb_row

data remove storage {ns}:temp _lb_walk[0]
$function {base}/render_next {{kind:"$(kind)"}}
""")
	write_versioned_function("stats/board/row_player", f"""
$data modify storage {ns}:temp _lb_row.name set from storage {ns}:stats players."$(uuid)".name
$data modify storage {ns}:temp _lb_row.level set from storage {ns}:stats players."$(uuid)".level
data modify storage {ns}:temp _lb_row.lmp set from storage {ns}:temp _lb_row.level.mp
data modify storage {ns}:temp _lb_row.lzb set from storage {ns}:temp _lb_row.level.zb
""")
	## The record, then who holds it. A row ends on what gives it the same width as the others, which a menu needs to line them up.
	name: str = '{text:"$(name)",color:"yellow"}'
	players: str = '{text:"  /  $(players)P",color:"gray"}'
	rows: dict[str, tuple[str, str]] = {
		"level_mp": (f'{{text:"Level",color:"gray"}},{at_right('{text:"$(lmp)",color:"aqua"}', 20)}', name),
		"level_zb": (f'{{text:"Level",color:"gray"}},{at_right('{text:"$(lzb)",color:"aqua"}', 20)}', name),
		"zb_map": (f'{{text:"Round $(value)",color:"red"}},{players}', "$(members)"),
		"mi_map": (f'{{text:"$(min):$(pad)$(sec)",color:"aqua"}},{players}', "$(members)"),
	}
	for kind, (record, holders) in rows.items():
		if kind.endswith("_map"):
			write_versioned_function(f"stats/board/row_{kind}", f"""
$data modify storage {ns}:temp _lb_lines append value ["",{{text:"#$(rank)  ",color:"gold"}},{record},"\\n",{holders},"\\n\\n"]
""")
			continue
		write_versioned_function(f"stats/board/row_{kind}", f"""
$data modify storage {ns}:temp _lb_lines append value ["",{at_right('{text:"#$(rank)",color:"gold"}', 18)},{blank(6)},{record},{blank(6)},{holders},[{backwards(holders)},{blank(80)},"\\n"]]
""")


def write_board_dialogs(ns: str, version: str) -> None:
	""" Write the leaderboards menu, the map lists and a board's page with the viewer's rank. """
	base: str = f"{ns}:v{version}/stats/board"
	trigger: str = f"/trigger {ns}.player.config set"
	menu: str = ",".join((
		f'{{label:{{text:"Multiplayer Level",color:"gold"}},action:{{type:"run_command",command:"{trigger} {TRIG_LEADERBOARDS + 1}"}}}}',
		f'{{label:{{text:"Zombies Level",color:"green"}},action:{{type:"run_command",command:"{trigger} {TRIG_LEADERBOARDS + 2}"}}}}',
		f'{{label:{{text:"Zombies Maps",color:"red"}},action:{{type:"run_command",command:"{trigger} {TRIG_LEADERBOARDS + 3}"}}}}',
		f'{{label:{{text:"Missions Maps",color:"aqua"}},action:{{type:"run_command",command:"{trigger} {TRIG_LEADERBOARDS + 4}"}}}}',
		f'{{label:{{text:"Settings",color:"gray"}},action:{{type:"run_command",command:"{trigger} 1"}}}}',
	))
	write_versioned_function("stats/board/menu", f"""
data modify storage {ns}:temp dialog set value {{type:"minecraft:multi_action",title:["","🏆 ",{{text:"Leaderboards",color:"gold",bold:true}}],actions:[{menu}],columns:2,pause:false,after_action:"none",exit_action:{Dialogs.close_done_snbt()}}}
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")

	## Run from the trigger dispatch, as the viewer.
	write_versioned_function("stats/board/dispatch", f"""
execute if score @s {ns}.player.config matches {TRIG_LEADERBOARDS} run return run function {base}/menu
execute if score @s {ns}.player.config matches {TRIG_LEADERBOARDS + 1} run return run function {base}/show {{path:"level_mp[]",kind:"level_mp",title:"Multiplayer Level",filters:0b}}
execute if score @s {ns}.player.config matches {TRIG_LEADERBOARDS + 2} run return run function {base}/show {{path:"level_zb[]",kind:"level_zb",title:"Zombies Level",filters:0b}}
execute if score @s {ns}.player.config matches {TRIG_LEADERBOARDS + 3} run return run function {base}/maps {{mode:"zombies",base:{TRIG_LB_ZB_MAP_BASE},step:{MAP_FILTERS}}}
execute if score @s {ns}.player.config matches {TRIG_LEADERBOARDS + 4} run return run function {base}/maps {{mode:"missions",base:{TRIG_LB_MI_MAP_BASE},step:{MAP_FILTERS}}}
execute if score @s {ns}.player.config matches {TRIG_LB_ZB_MAP_BASE}..{TRIG_LB_ZB_MAP_BASE + 999} run return run function {base}/zb_map_trigger
execute if score @s {ns}.player.config matches {TRIG_LB_MI_MAP_BASE}..{TRIG_LB_ZB_MAP_BASE - 1} run return run function {base}/mi_map_trigger
""")

	## Macro {mode, base, step}: one button per map of the mode, its trigger `base + index * step`.
	write_versioned_function("stats/board/maps", f"""
data modify storage {ns}:temp dialog set value {{type:"minecraft:multi_action",title:["","🏆 ",{{text:"Pick a map",color:"gold",bold:true}}],actions:[],columns:2,pause:false,after_action:"none",exit_action:{Dialogs.close_done_snbt()}}}
$data modify storage {ns}:temp _lb_maps set from storage {ns}:maps $(mode)
$scoreboard players set #lb_t {ns}.data $(base)
$scoreboard players set #lb_step {ns}.data $(step)
function {base}/maps_next
data modify storage {ns}:temp dialog.actions append value {{label:{{text:"Back",color:"gray"}},action:{{type:"run_command",command:"{trigger} {TRIG_LEADERBOARDS}"}}}}
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")
	write_versioned_function("stats/board/maps_next", f"""
execute unless data storage {ns}:temp _lb_maps[0] run return 0
execute store result storage {ns}:temp _lb_maps[0].trigger int 1 run scoreboard players get #lb_t {ns}.data
function {base}/maps_button with storage {ns}:temp _lb_maps[0]
scoreboard players operation #lb_t {ns}.data += #lb_step {ns}.data
data remove storage {ns}:temp _lb_maps[0]
function {base}/maps_next
""")
	write_versioned_function("stats/board/maps_button", f'$data modify storage {ns}:temp dialog.actions append value {{label:{{text:"$(name)",color:"yellow"}},action:{{type:"run_command",command:"{trigger} $(trigger)"}}}}')

	## The map index and the filter come out of the trigger value; filter 0 is every player count.
	for mode, trigger_base in (("zb", TRIG_LB_ZB_MAP_BASE), ("mi", TRIG_LB_MI_MAP_BASE)):
		write_versioned_function(f"stats/board/{mode}_map_trigger", f"""
scoreboard players set #lb_step {ns}.data {MAP_FILTERS}
scoreboard players operation #lb_t {ns}.data = @s {ns}.player.config
scoreboard players remove #lb_t {ns}.data {trigger_base}
scoreboard players operation #lb_f {ns}.data = #lb_t {ns}.data
scoreboard players operation #lb_f {ns}.data %= #lb_step {ns}.data
scoreboard players operation #lb_t {ns}.data /= #lb_step {ns}.data
data modify storage {ns}:temp _lb_view set value {{kind:"{mode}_map",filters:1b}}
execute store result storage {ns}:temp _lb_view.i int 1 run scoreboard players get #lb_t {ns}.data
execute store result storage {ns}:temp _lb_view.f int 1 run scoreboard players get #lb_f {ns}.data
execute store result storage {ns}:temp _lb_view.trigger int 1 run scoreboard players operation #lb_t {ns}.data *= #lb_step {ns}.data
execute store result storage {ns}:temp _lb_view.trigger int 1 run scoreboard players add #lb_t {ns}.data {trigger_base}
function {base}/{mode}_map_view with storage {ns}:temp _lb_view
""")
	write_versioned_function("stats/board/zb_map_view", f"""
$data modify storage {ns}:temp _lb_view.map set from storage {ns}:maps zombies[$(i)]
$data modify storage {ns}:temp _lb_view.bucket set value "$(f)"
execute if data storage {ns}:temp _lb_view{{f:0}} run data modify storage {ns}:temp _lb_view.bucket set value "all"
data modify storage {ns}:temp _lb_view.id set from storage {ns}:temp _lb_view.map.id
data modify storage {ns}:temp _lb_view.name set from storage {ns}:temp _lb_view.map.name
data remove storage {ns}:temp _lb_view.map
function {base}/zb_map_path with storage {ns}:temp _lb_view
""")
	write_versioned_function("stats/board/zb_map_path", f"""
$data modify storage {ns}:temp _lb_view.path set value 'zb_map."$(id)"."$(bucket)"[]'
$data modify storage {ns}:temp _lb_view.title set value "$(name)"
function {base}/show with storage {ns}:temp _lb_view
""")
	write_versioned_function("stats/board/mi_map_view", f"""
$data modify storage {ns}:temp _lb_view.map set from storage {ns}:maps missions[$(i)]
data modify storage {ns}:temp _lb_view.id set from storage {ns}:temp _lb_view.map.id
data modify storage {ns}:temp _lb_view.name set from storage {ns}:temp _lb_view.map.name
data remove storage {ns}:temp _lb_view.map
function {base}/mi_map_path with storage {ns}:temp _lb_view
""")
	write_versioned_function("stats/board/mi_map_path", f"""
$data modify storage {ns}:temp _lb_view.path set value 'mi_map."$(id)"[]'
$execute unless data storage {ns}:temp _lb_view{{f:0}} run data modify storage {ns}:temp _lb_view.path set value 'mi_map."$(id)"[{{players:$(f)}}]'
$data modify storage {ns}:temp _lb_view.title set value "$(name)"
function {base}/show with storage {ns}:temp _lb_view
""")

	## Macro {path, kind, title, filters}, `filters` rendered as 1 or 0: the top rows, the viewer's rank, and for a map the player count filters.
	# Filters and Back sit in the body, above the rows: a dialog draws its buttons below its body, where they would move with each board's length.
	filter_buttons: list[str] = [
		Dialogs.btn(label, f"{trigger} $(f{index})", "aqua", action="run_command")
		for index, label in enumerate(("All", *(f"{n}P" for n in range(1, MAP_FILTERS))))
	]
	back: str = Dialogs.btn("Back", f"{trigger} {TRIG_LEADERBOARDS}", "gray", action="run_command")
	write_versioned_function("stats/board/show", f"""
$function {base}/render {{path:'$(path)',kind:"$(kind)"}}
$data modify storage {ns}:temp dialog set value {{type:"minecraft:notice",title:["","🏆 ",{{text:"$(title)",color:"gold",bold:true}}],body:[{{type:"minecraft:plain_message",width:400,contents:[""]}},{{type:"minecraft:plain_message",width:600,contents:[""]}}],pause:false,after_action:"none",action:{Dialogs.close_done_snbt()}}}
data modify storage {ns}:temp dialog.body[1].contents append from storage {ns}:temp _lb_lines[]
execute unless data storage {ns}:temp _lb_lines[0] run data modify storage {ns}:temp dialog.body[1].contents append value {{text:"No entries yet",color:"gray"}}

data modify storage {ns}:temp _lb_walk set value []
$data modify storage {ns}:temp _lb_walk append from storage {ns}:stats leaderboards.$(path)
data modify storage {ns}:temp _lb_me set from entity @s UUID
data modify storage {ns}:temp _lb_my.u set from entity @s UUID
scoreboard players set #lb_k {ns}.data 1
execute store success score #lb_found {ns}.data run function {base}/find_me
execute if score #lb_found {ns}.data matches 1 store result storage {ns}:temp _lb_rank.k int 1 run scoreboard players get #lb_k {ns}.data
execute if score #lb_found {ns}.data matches 1 run function {base}/show_rank with storage {ns}:temp _lb_rank

$data modify storage {ns}:temp _lb_f set value $(filters)
execute if data storage {ns}:temp {{_lb_f:1}} run function {base}/filters with storage {ns}:temp _lb_view
data modify storage {ns}:temp dialog.body[0].contents append value {back}
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")
	write_versioned_function("stats/board/find_me", f"""
execute unless data storage {ns}:temp _lb_walk[0] run return fail

# A game record lists its players; every other entry is one player's.
execute if data storage {ns}:temp _lb_walk[0].uuids store success score #lb_diff {ns}.data run function {base}/find_in_game with storage {ns}:temp _lb_my
execute if data storage {ns}:temp _lb_walk[0].uuids if score #lb_diff {ns}.data matches 1 run return 1

execute if data storage {ns}:temp _lb_walk[0].uuid run data modify storage {ns}:temp _lb_cmp set from storage {ns}:temp _lb_walk[0].uuid
execute if data storage {ns}:temp _lb_walk[0].uuid store success score #lb_diff {ns}.data run data modify storage {ns}:temp _lb_cmp set from storage {ns}:temp _lb_me
execute if data storage {ns}:temp _lb_walk[0].uuid if score #lb_diff {ns}.data matches 0 run return 1
scoreboard players add #lb_k {ns}.data 1
data remove storage {ns}:temp _lb_walk[0]
return run function {base}/find_me
""")
	write_versioned_function("stats/board/find_in_game", f"""
$execute if data storage {ns}:temp _lb_walk[0].uuids[{{u:$(u)}}] run return 1
return fail
""")
	write_versioned_function("stats/board/show_rank", f'$data modify storage {ns}:temp dialog.body append value {{type:"minecraft:plain_message",contents:["",{{text:"Your rank",color:"gray"}},": ",{{text:"#$(k)",color:"gold"}}]}}')
	write_versioned_function("stats/board/filters", "\n".join((
		f"$scoreboard players set #lb_t {ns}.data $(trigger)",
		*(f"execute store result storage {ns}:temp _lb_view.f{index} int 1 run scoreboard players add #lb_t {ns}.data {min(index, 1)}" for index in range(MAP_FILTERS)),
		f"function {base}/filters_add with storage {ns}:temp _lb_view",
	)))
	write_versioned_function("stats/board/filters_add", "\n".join(f'$data modify storage {ns}:temp dialog.body[0].contents append value [{button},"  "]' for button in filter_buttons))


def write_holograms(ns: str, version: str) -> None:
	""" Write the public functions a repeat command block runs to show a board above itself, the way Switch places its lobby boards. """
	base: str = f"{ns}:v{version}/stats/board"
	# Path under `{ns}:stats leaderboards` and title of each board, the map ones taking `map` and `players` as macro arguments.
	boards: dict[str, tuple[str, str]] = {
		"level_mp": ("level_mp", "Multiplayer Level"),
		"level_zb": ("level_zb", "Zombies Level"),
		"zb_map": ('zb_map."$(map)"."$(players)"', "$(map)"),
		"mi_map": ('mi_map."$(map)"', "$(map)"),
	}
	for kind, (path, title) in boards.items():
		macro: str = "$" if "$(" in path else ""
		maps = "missions" if kind == "mi_map" else "zombies"
		map_name = f'$data modify storage {ns}:temp _lb_cb.title set from storage {ns}:maps {maps}[{{id:"$(map)"}}].name' if macro else ""
		write_function(f"{ns}:leaderboard/{kind}", f"""
# A repeat command block runs this every tick; once a second is enough.
scoreboard players operation #lb_tick {ns}.data = #total_tick {ns}.data
scoreboard players operation #lb_tick {ns}.data %= #20 {ns}.data
execute unless score #lb_tick {ns}.data matches 0 run return 0
{macro}data modify storage {ns}:temp _lb_cb set value {{kind:"{kind}",path:'{path}[]',title:"{title}",wall:{int(kind.endswith("_map"))}}}
{map_name}
execute positioned ~ ~0.5 ~ run function {base}/hologram
""")

	rank = at_right('{text:"#$(rank)",color:"gold"}', 18)
	size = at_right('{text:"$(players)P",color:"gray"}', 18)
	for kind, record in (("zb_map", "Round $(value)"), ("mi_map", "$(min):$(pad)$(sec)")):
		score = at_left(f'{{text:"{record}",color:"aqua"}}', 64)
		write_versioned_function(f"stats/board/wall_{kind}", f"""
$data modify storage {ns}:temp _lb_lines append value ["",{rank},{blank(7)},{score},{size},{blank(8)}]
function {base}/wall_names
data modify storage {ns}:temp _lb_lines append value "\\n"
""")
	# Two 16-character names and their separator fit beside the score. The dialog keeps the entire team.
	names = "\n".join(f"data modify storage {ns}:temp _lb_lines append from storage {ns}:temp _lb_row.members[{i}]" for i in range(3))
	write_versioned_function("stats/board/wall_names", f"""
{names}
execute unless data storage {ns}:temp _lb_row.members[4] run return 0
execute store result score #lb_more {ns}.data run data get storage {ns}:temp _lb_row.players
execute store result storage {ns}:temp _lb_row.more int 1 run scoreboard players remove #lb_more {ns}.data 2
function {base}/wall_more with storage {ns}:temp _lb_row
""")
	write_versioned_function("stats/board/wall_more", f'$data modify storage {ns}:temp _lb_lines append value {{text:" +$(more)",color:"yellow"}}')

	write_versioned_function("stats/board/hologram", f"""
execute unless entity @a[distance=..{HOLOGRAM_RANGE}] run return run kill @e[type=minecraft:text_display,tag={ns}.lb_text,distance=..0.1]
execute if entity @e[type=minecraft:text_display,tag={ns}.lb_text,distance=..0.1] run return 0

execute store result score #lb_wall {ns}.data run data get storage {ns}:temp _lb_cb.wall
function {base}/render with storage {ns}:temp _lb_cb
scoreboard players set #lb_wall {ns}.data 0
data modify storage {ns}:temp _lb_text set value ["",{{text:"",color:"gold",bold:true}},"\\n"]
data modify storage {ns}:temp _lb_text[1].text set from storage {ns}:temp _lb_cb.title
execute if data storage {ns}:temp _lb_cb{{wall:0}} run data modify storage {ns}:temp _lb_lines[][-1] set value "\\n"
data modify storage {ns}:temp _lb_text append from storage {ns}:temp _lb_lines[]
execute unless data storage {ns}:temp _lb_lines[0] run data modify storage {ns}:temp _lb_text append value {{text:"No entries yet",color:"gray"}}
summon minecraft:text_display ~ ~ ~ {{Tags:["{ns}.lb_text","{ns}.lb_new"],billboard:"fixed",alignment:"center",line_width:250,background:0,shadow:true}}
tp @n[type=minecraft:text_display,tag={ns}.lb_new] ~ ~ ~ ~ ~
execute if data storage {ns}:temp _lb_cb{{wall:1}} run data merge entity @n[type=minecraft:text_display,tag={ns}.lb_new] {{alignment:"left",line_width:350,transformation:{{scale:[0.8f,0.8f,0.8f]}}}}
execute if data storage {ns}:temp _lb_cb{{wall:0}} run data modify entity @n[type=minecraft:text_display,tag={ns}.lb_new] transformation.scale set value [0.75f,0.75f,0.75f]
data modify entity @n[type=minecraft:text_display,tag={ns}.lb_new] text set from storage {ns}:temp _lb_text
tag @e[type=minecraft:text_display,tag={ns}.lb_new] remove {ns}.lb_new
""")
	write_load_file(f"execute in {ns}:multiplayer run function {base}/refresh_holograms")
	write_versioned_function("stats/board/refresh_holograms", f"kill @e[type=minecraft:text_display,tag={ns}.lb_text]")


def write_board_admin(ns: str, version: str) -> None:
	""" Write the operator dialog resetting one map's leaderboard. """
	base: str = f"{ns}:v{version}/stats/board"
	write_versioned_function("stats/admin/boards", f"""
data modify storage {ns}:temp dialog set value {{type:"minecraft:multi_action",title:{{text:"Reset a Map Leaderboard",color:"red",bold:true}},actions:[],columns:2,exit_action:{{label:{{translate:"gui.done"}}}}}}
data modify storage {ns}:temp _lb_maps set from storage {ns}:maps zombies
function {base}/admin_next {{board:"zb_map",label:"Zombies"}}
data modify storage {ns}:temp _lb_maps set from storage {ns}:maps missions
function {base}/admin_next {{board:"mi_map",label:"Missions"}}
function {ns}:v{version}/multiplayer/show_dialog with storage {ns}:temp
""")
	write_versioned_function("stats/board/admin_next", f"""
execute unless data storage {ns}:temp _lb_maps[0] run return 0
$data modify storage {ns}:temp _lb_maps[0].board set value "$(board)"
$data modify storage {ns}:temp _lb_maps[0].label set value "$(label)"
function {base}/admin_button with storage {ns}:temp _lb_maps[0]
data remove storage {ns}:temp _lb_maps[0]
$function {base}/admin_next {{board:"$(board)",label:"$(label)"}}
""")
	write_versioned_function("stats/board/admin_button", f'$data modify storage {ns}:temp dialog.actions append value {{label:{{text:"$(label): $(name)",color:"yellow"}},action:{{type:"run_command",command:"/function {ns}:v{version}/stats/admin/reset_board {{board:$(board),id:$(id)}}"}}}}')
	write_versioned_function("stats/admin/reset_board", f"""
$data remove storage {ns}:stats leaderboards.$(board)."$(id)"
function {base}/refresh_holograms
$tellraw @s [{MGS_TAG},{{"text":"Leaderboard reset: $(id)","color":"yellow"}}]
""")

	## Macro {uuid}: takes the player out of every board, since an insertion keeps the better of the old and new entries.
	write_versioned_function("stats/board/forget", f"""
$data remove storage {ns}:stats leaderboards.level_mp[{{uuid:$(uuid)}}]
$data remove storage {ns}:stats leaderboards.level_zb[{{uuid:$(uuid)}}]
$data remove storage {ns}:stats leaderboards.time[{{uuid:$(uuid)}}]
data modify storage {ns}:temp _fg set value {{}}
$data modify storage {ns}:temp _fg.uuid set value $(uuid)
data modify storage {ns}:temp _fg.maps set from storage {ns}:maps zombies
function {base}/forget_zb_next
data modify storage {ns}:temp _fg.maps set from storage {ns}:maps missions
function {base}/forget_mi_next
function {base}/refresh_holograms
""")
	## A record belongs to everyone who was in that game: only the solo ones go.
	solo: str = "[{players:1,uuids:[{u:$(uuid)}]}]"
	entries: dict[str, tuple[str, ...]] = {
		"zb": tuple(f'zb_map."$(id)".{bucket}{solo}' for bucket in ("all", '"1"')),
		"mi": (f'mi_map."$(id)"{solo}',),
	}
	for kind, paths in entries.items():
		write_versioned_function(f"stats/board/forget_{kind}_one", "\n".join(f"$data remove storage {ns}:stats leaderboards.{path}" for path in paths))
		write_versioned_function(f"stats/board/forget_{kind}_next", f"""
execute unless data storage {ns}:temp _fg.maps[0] run return 0
data modify storage {ns}:temp _fg.id set from storage {ns}:temp _fg.maps[0].id
function {base}/forget_{kind}_one with storage {ns}:temp _fg
data remove storage {ns}:temp _fg.maps[0]
function {base}/forget_{kind}_next
""")

