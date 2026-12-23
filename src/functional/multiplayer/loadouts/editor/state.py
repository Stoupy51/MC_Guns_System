""" Per-player editor state, the Pick-10 budget recompute and the snapshot/commit pattern. """
# Imports
from stewbeet import McFunction, Mem, write_versioned_function

from .....config.catalogs import (
	COST_GRENADE,
	COST_PERK,
	COST_PRIMARY_MAG,
	COST_PRIMARY_SCOPE,
	COST_PRIMARY_WEAPON,
	COST_SECONDARY_MAG,
	COST_SECONDARY_SCOPE,
	COST_SECONDARY_WEAPON,
	PICK10_TOTAL,
)
from ....helpers import MGS_TAG
from .shared import editor_fn, empty_state


# Functions
def write_editor_state() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	fn: str = editor_fn(ns, version)

	## Each player's editor state lives in {ns}:editor.{pid}: loaded into {ns}:temp editor at dispatch start, saved back at the end.
	write_versioned_function("multiplayer/editor/load_state", f"""
# The player's slot is created first: on a failed copy (first use), {ns}:temp editor would keep another player's state.
$execute unless data storage {ns}:editor "$(_pid)" run data modify storage {ns}:editor "$(_pid)" set value {{}}
$data modify storage {ns}:temp editor set from storage {ns}:editor "$(_pid)"
""")
	write_versioned_function("multiplayer/editor/save_state", f"""
$data modify storage {ns}:editor "$(_pid)" set from storage {ns}:temp editor
""")

	## State init, budget recompute, and the snapshot and commit pattern.
	write_versioned_function("multiplayer/editor/init_state", f"""
data modify storage {ns}:temp editor set value {empty_state()}
""")

	## Pick-10 cost of the current state; magazines only count when their gun is picked.
	recompute_points: McFunction = f"""
scoreboard players set #lc_cost {ns}.data 0
"""
	for prefix, w_cost, s_cost, m_cost in [
		("primary", COST_PRIMARY_WEAPON, COST_PRIMARY_SCOPE, COST_PRIMARY_MAG),
		("secondary", COST_SECONDARY_WEAPON, COST_SECONDARY_SCOPE, COST_SECONDARY_MAG),
	]:
		recompute_points += f"""
execute unless data storage {ns}:temp editor{{{prefix}:""}} run scoreboard players add #lc_cost {ns}.data {w_cost}
execute unless data storage {ns}:temp editor{{{prefix}:""}} unless data storage {ns}:temp editor{{{prefix}_scope:""}} run scoreboard players add #lc_cost {ns}.data {s_cost}
execute unless data storage {ns}:temp editor{{{prefix}:""}} store result score #lc_t {ns}.data run data get storage {ns}:temp editor.{prefix}_mag_count {m_cost}
execute unless data storage {ns}:temp editor{{{prefix}:""}} run scoreboard players operation #lc_cost {ns}.data += #lc_t {ns}.data
"""
	recompute_points += f"""
execute unless data storage {ns}:temp editor{{equip_slot1:""}} run scoreboard players add #lc_cost {ns}.data {COST_GRENADE}
execute unless data storage {ns}:temp editor{{equip_slot2:""}} run scoreboard players add #lc_cost {ns}.data {COST_GRENADE}

# `data get` on a list takes no scale (it fails silently, letting players overspend), so the count is multiplied by the cost.
execute store result score #lc_t {ns}.data run data get storage {ns}:temp editor.perks
scoreboard players operation #lc_t {ns}.data *= #{COST_PERK} {ns}.data
scoreboard players operation #lc_cost {ns}.data += #lc_t {ns}.data
scoreboard players set @s {ns}.mp.edit_points {PICK10_TOTAL}
scoreboard players operation @s {ns}.mp.edit_points -= #lc_cost {ns}.data

# Every menu of the editor draws the budget from it (see points_component).
execute store result storage {ns}:temp _dlg.pts int 1 run scoreboard players get @s {ns}.mp.edit_points
execute store result storage {ns}:temp _dlg.used int 1 run scoreboard players get #lc_cost {ns}.data
execute store result storage {ns}:temp _dlg.end int 1 run scoreboard players add #lc_cost {ns}.data {PICK10_TOTAL}
function {fn}/points_pips with storage {ns}:temp _dlg
"""
	write_versioned_function("multiplayer/editor/recompute_points", recompute_points)

	## A window of PICK10_TOTAL characters over as many loaded bullets then as many empty ones, moved by one per point spent.
	write_versioned_function("multiplayer/editor/points_pips", f"""
data modify storage {ns}:temp _pips set value "{"A" * PICK10_TOTAL}{"B" * PICK10_TOTAL}"
$data modify storage {ns}:temp _dlg.pips set string storage {ns}:temp _pips $(used) $(end)
""")

	## Callers snapshot {ns}:temp editor into {ns}:temp _ed_bak, mutate, then `execute store success score #ed_ok ... run function .../commit_check`.
	## On overflow the change is reverted and the player told.
	write_versioned_function("multiplayer/editor/commit_check", f"""
function {fn}/recompute_points
execute if score @s {ns}.mp.edit_points matches 0.. run return 1

data modify storage {ns}:temp editor set from storage {ns}:temp _ed_bak
function {fn}/recompute_points
tellraw @s [{MGS_TAG},{{"text":"Not enough points for that!","color":"red"}}]
return fail
""")

