""" Shared boundary functions: min/max folding, forceload, and the out-of-bounds check. """
# Imports
from stewbeet import Mem, write_versioned_function

from ..helpers.probes import Probe


# Functions
def write_shared_bounds_functions() -> None:
		ns: str = Mem.ctx.project_id
		version: str = Mem.ctx.project_version

		# Min and max over every boundary corner (2 or more, any order), offset by the base, so 4- and 8-corner areas work.
		write_versioned_function("shared/load_bounds", f"""
$data modify storage {ns}:temp _bnd_corners set from storage {ns}:$(mode) game.map.boundaries

# Min (#bound_*1) and max (#bound_*2) start at the first corner.
execute store result score #bound_x1 {ns}.data run data get storage {ns}:temp _bnd_corners[0][0]
execute store result score #bound_y1 {ns}.data run data get storage {ns}:temp _bnd_corners[0][1]
execute store result score #bound_z1 {ns}.data run data get storage {ns}:temp _bnd_corners[0][2]
scoreboard players operation #bound_x2 {ns}.data = #bound_x1 {ns}.data
scoreboard players operation #bound_y2 {ns}.data = #bound_y1 {ns}.data
scoreboard players operation #bound_z2 {ns}.data = #bound_z1 {ns}.data

# The rest are folded into the running box.
data remove storage {ns}:temp _bnd_corners[0]
execute if data storage {ns}:temp _bnd_corners[0] run function {ns}:v{version}/shared/fold_bounds
data remove storage {ns}:temp _bnd_corners

# Corners are relative to the map base.
scoreboard players operation #bound_x1 {ns}.data += #gm_base_x {ns}.data
scoreboard players operation #bound_y1 {ns}.data += #gm_base_y {ns}.data
scoreboard players operation #bound_z1 {ns}.data += #gm_base_z {ns}.data
scoreboard players operation #bound_x2 {ns}.data += #gm_base_x {ns}.data
scoreboard players operation #bound_y2 {ns}.data += #gm_base_y {ns}.data
scoreboard players operation #bound_z2 {ns}.data += #gm_base_z {ns}.data
$scoreboard players operation #$(mode)_bound_x1 {ns}.data = #bound_x1 {ns}.data
$scoreboard players operation #$(mode)_bound_y1 {ns}.data = #bound_y1 {ns}.data
$scoreboard players operation #$(mode)_bound_z1 {ns}.data = #bound_z1 {ns}.data
$scoreboard players operation #$(mode)_bound_x2 {ns}.data = #bound_x2 {ns}.data
$scoreboard players operation #$(mode)_bound_y2 {ns}.data = #bound_y2 {ns}.data
$scoreboard players operation #$(mode)_bound_z2 {ns}.data = #bound_z2 {ns}.data
""")

		# Fold the head corner, then recurse over the tail.
		write_versioned_function("shared/fold_bounds", f"""
execute store result score #bc_x {ns}.data run data get storage {ns}:temp _bnd_corners[0][0]
execute store result score #bc_y {ns}.data run data get storage {ns}:temp _bnd_corners[0][1]
execute store result score #bc_z {ns}.data run data get storage {ns}:temp _bnd_corners[0][2]
execute if score #bc_x {ns}.data < #bound_x1 {ns}.data run scoreboard players operation #bound_x1 {ns}.data = #bc_x {ns}.data
execute if score #bc_x {ns}.data > #bound_x2 {ns}.data run scoreboard players operation #bound_x2 {ns}.data = #bc_x {ns}.data
execute if score #bc_y {ns}.data < #bound_y1 {ns}.data run scoreboard players operation #bound_y1 {ns}.data = #bc_y {ns}.data
execute if score #bc_y {ns}.data > #bound_y2 {ns}.data run scoreboard players operation #bound_y2 {ns}.data = #bc_y {ns}.data
execute if score #bc_z {ns}.data < #bound_z1 {ns}.data run scoreboard players operation #bound_z1 {ns}.data = #bc_z {ns}.data
execute if score #bc_z {ns}.data > #bound_z2 {ns}.data run scoreboard players operation #bound_z2 {ns}.data = #bc_z {ns}.data
data remove storage {ns}:temp _bnd_corners[0]
execute if data storage {ns}:temp _bnd_corners[0] run function {ns}:v{version}/shared/fold_bounds
""")

		## Loads the bounds of a game's map up to 256 chunks, one by one: only those it loads itself are released at its end, the server may keep others of its own.
		write_versioned_function("shared/keep_bounds", f"""
scoreboard players operation #chunk_x {ns}.data = #bound_x2 {ns}.data
scoreboard players operation #chunk_z {ns}.data = #bound_z2 {ns}.data
scoreboard players operation #chunk_x {ns}.data -= #bound_x1 {ns}.data
scoreboard players operation #chunk_z {ns}.data -= #bound_z1 {ns}.data
execute if score #chunk_x {ns}.data matches 4096.. run return fail
execute if score #chunk_z {ns}.data matches 4096.. run return fail
scoreboard players operation #chunk_x {ns}.data *= #chunk_z {ns}.data
execute if score #chunk_x {ns}.data matches 65536.. run return fail

$data modify storage {ns}:temp _chunk.mode set value "$(mode)"
scoreboard players operation #chunk_x {ns}.data = #bound_x1 {ns}.data
function {ns}:v{version}/shared/keep_columns
""")
		write_versioned_function("shared/keep_columns", f"""
scoreboard players operation #chunk_z {ns}.data = #bound_z1 {ns}.data
function {ns}:v{version}/shared/keep_rows
execute if score #chunk_x {ns}.data = #bound_x2 {ns}.data run return 1

# A step of one chunk, the last one shorter to end on the bound.
scoreboard players add #chunk_x {ns}.data 16
scoreboard players operation #chunk_x {ns}.data < #bound_x2 {ns}.data
function {ns}:v{version}/shared/keep_columns
""")
		write_versioned_function("shared/keep_rows", f"""
execute store result storage {ns}:temp _chunk.x int 1 run scoreboard players get #chunk_x {ns}.data
execute store result storage {ns}:temp _chunk.z int 1 run scoreboard players get #chunk_z {ns}.data
function {ns}:v{version}/shared/keep_chunk with storage {ns}:temp _chunk
execute if score #chunk_z {ns}.data = #bound_z2 {ns}.data run return 1

scoreboard players add #chunk_z {ns}.data 16
scoreboard players operation #chunk_z {ns}.data < #bound_z2 {ns}.data
function {ns}:v{version}/shared/keep_rows
""")
		write_versioned_function("shared/keep_chunk", f"""
$execute store success score #chunk_added {ns}.data run forceload add $(x) $(z)
$execute if score #chunk_added {ns}.data matches 1 run data modify storage {ns}:$(mode) game.kept_chunks append value {{x:$(x),z:$(z)}}
""")

		## Leaves 1 in #map_loaded once every chunk a mode keeps is loaded with its entities. Usage: {mode:"zombies"}
		write_versioned_function("shared/check_map_loaded", f"""
scoreboard players set #map_loaded {ns}.data 1
data remove storage {ns}:temp _load_iter
$data modify storage {ns}:temp _load_iter set from storage {ns}:$(mode) game.kept_chunks
execute if data storage {ns}:temp _load_iter[0] run function {ns}:v{version}/shared/check_chunks_loaded with storage {ns}:temp _load_iter[0]
""")
		write_versioned_function("shared/check_chunks_loaded", f"""
$execute unless loaded $(x) 0 $(z) run return run scoreboard players set #map_loaded {ns}.data 0
data remove storage {ns}:temp _load_iter[0]
execute if data storage {ns}:temp _load_iter[0] run function {ns}:v{version}/shared/check_chunks_loaded with storage {ns}:temp _load_iter[0]
""")

		write_versioned_function("shared/release_chunks", f"""
$execute unless data storage {ns}:$(mode) game.kept_chunks[0] run return 0
$function {ns}:v{version}/shared/release_chunk with storage {ns}:$(mode) game.kept_chunks[0]
$data remove storage {ns}:$(mode) game.kept_chunks[0]
$function {ns}:v{version}/shared/release_chunks {{mode:"$(mode)"}}
""")
		write_versioned_function("shared/release_chunk", "$forceload remove $(x) $(z)")

		# Run as an entity at its position; missions and zombies use it, multiplayer uses bounds_kill for kill tracking.
		write_versioned_function("shared/check_bounds", f"""
{Probe.pos()}
execute store result score @s {ns}.mp.bx run data get storage {ns}:temp _probe_pos[0]
execute store result score @s {ns}.mp.by run data get storage {ns}:temp _probe_pos[1]
execute store result score @s {ns}.mp.bz run data get storage {ns}:temp _probe_pos[2]

execute if score @s {ns}.mp.bx < #bound_x1 {ns}.data run return run damage @s 10000 out_of_world
execute if score @s {ns}.mp.bx > #bound_x2 {ns}.data run return run damage @s 10000 out_of_world
execute if score @s {ns}.mp.by < #bound_y1 {ns}.data run return run damage @s 10000 out_of_world
execute if score @s {ns}.mp.by > #bound_y2 {ns}.data run return run damage @s 10000 out_of_world
execute if score @s {ns}.mp.bz < #bound_z1 {ns}.data run return run damage @s 10000 out_of_world
execute if score @s {ns}.mp.bz > #bound_z2 {ns}.data run return run damage @s 10000 out_of_world
""")

