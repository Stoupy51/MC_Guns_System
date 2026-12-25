""" Bomb sites: summoning the marked objectives, deciding which side defends them, and giving the map its blocks back.

Shared by Search & Destroy and Demolition: both mark a chest under a floating letter on the map.
Both also decide before the first round which team stands next to the objective, since that team defends it.

A variant's functions are written into its path (`multiplayer/gamemodes/<key>/...`) and use its key for scratch names, so the two modes stay independent at runtime.
`restore_blocks` is written once, under `multiplayer/gamemodes/bomb/`: every match stop runs it.
"""
# Imports
from stewbeet import Mem, write_load_file, write_versioned_function

from ..base import GameModeVariant
from ..zone_art import DASHES, RING
from ..zones import BOMB_SITE, letter_lines, summon_waypoint, summon_zone

# Constants
SITE_RANGE: float = 3.0
""" Blocks from a site where its bomb can be planted or defused. """

BACKUP_X: int = -30000000
BACKUP_Z: int = 1601
""" The overworld chunk, far off any map and forced by the load, where the blocks under the sites wait: one column per site, going east. """


# Classes
class BombSites:
	""" Site markers and side selection, parameterised by the gamemode variant that owns them. """

	# Functions
	@staticmethod
	def setup_lines(variant: GameModeVariant, map_key: str) -> str:
		""" Return the setup lines that read a map's site list and kick off the summon loop.

		Args:
			variant: The mode these sites belong to; its key names the scratch storage.
			map_key: Key under `game.map` holding the `[[x, y, z], ...]` site list.
		Returns:
			str: Four commands, one per line.

		>>> BombSites.setup_lines.__doc__ is not None
		True
		"""
		ns, version, key = variant.ns, variant.version, variant.key
		# A match that never stopped left its chests: they must not be saved as the map's own blocks.
		return f"""function {ns}:v{version}/multiplayer/gamemodes/bomb/restore_blocks
scoreboard players set #{key}_site_idx {ns}.data 0
data modify storage {ns}:temp _{key}_iter set from storage {ns}:multiplayer game.map.{map_key}
execute if data storage {ns}:temp _{key}_iter[0] run function {ns}:v{version}/multiplayer/gamemodes/{key}/summon_obj"""

	@staticmethod
	def write_summoning(variant: GameModeVariant) -> None:
		""" Write `summon_obj` and `summon_obj_at`: the relative to absolute loop and the marker itself. """
		ns, version, key = variant.ns, variant.version, variant.key

		variant.sub("summon_obj", f"""
execute store result score #rx {ns}.data run data get storage {ns}:temp _{key}_iter[0][0]
execute store result score #ry {ns}.data run data get storage {ns}:temp _{key}_iter[0][1]
execute store result score #rz {ns}.data run data get storage {ns}:temp _{key}_iter[0][2]
scoreboard players operation #rx {ns}.data += #gm_base_x {ns}.data
scoreboard players operation #ry {ns}.data += #gm_base_y {ns}.data
scoreboard players operation #rz {ns}.data += #gm_base_z {ns}.data
execute store result storage {ns}:temp _{key}_pos.x double 1 run scoreboard players get #rx {ns}.data
execute store result storage {ns}:temp _{key}_pos.y double 1 run scoreboard players get #ry {ns}.data
execute store result storage {ns}:temp _{key}_pos.z double 1 run scoreboard players get #rz {ns}.data

{letter_lines(f"#{key}_site_idx", f"_{key}_pos")}
scoreboard players add #{key}_site_idx {ns}.data 1

# Where the blocks under the site are put aside, and the dimension they come back to.
execute store result score #site_slot {ns}.data run data get storage {ns}:multiplayer site_backups
scoreboard players remove #site_slot {ns}.data {-BACKUP_X}
execute store result storage {ns}:temp _{key}_pos.slot int 1 run scoreboard players get #site_slot {ns}.data
data modify storage {ns}:temp _{key}_pos.dimension set from storage {ns}:temp _enter.dimension

function {ns}:v{version}/multiplayer/gamemodes/{key}/summon_obj_at with storage {ns}:temp _{key}_pos
data remove storage {ns}:temp _{key}_iter[0]
execute if data storage {ns}:temp _{key}_iter[0] run function {ns}:v{version}/multiplayer/gamemodes/{key}/summon_obj
""")

		## The badge marks the site for both sides, and its letter names it in chat when the bomb goes down there.
		variant.sub("summon_obj_at", f"""
$summon minecraft:marker $(x) $(y) $(z) {{Tags:["{ns}.{key}_obj","{ns}.multiplayer_entity","{ns}.{key}_site_$(label)"],data:{{label:"$(label)"}}}}
{summon_waypoint(f"{key}_label", BOMB_SITE)}
{summon_zone(f"{key}_label", (RING, DASHES), 2 * SITE_RANGE, BOMB_SITE)}
# The record must match a saved column, or the restore would paste an older one over the map.
$execute positioned $(x) $(y) $(z) unless loaded ~ ~ ~ run return fail
$execute positioned $(x) $(y) $(z) store success storage {ns}:temp _{key}_pos.added byte 1 run forceload add ~ ~
data modify storage {ns}:multiplayer site_backups append from storage {ns}:temp _{key}_pos
$execute positioned $(x) $(y) $(z) run clone ~ ~ ~ ~ ~1 ~ to minecraft:overworld $(slot) 310 {BACKUP_Z} strict

# strict, here and on every later change: a block update would alter the neighbours of the site for good.
$execute positioned $(x) $(y) $(z) run setblock ~ ~ ~ chest strict
$execute positioned $(x) $(y) $(z) run setblock ~ ~1 ~ barrier strict
""")

	@staticmethod
	def write_side_picking(variant: GameModeVariant) -> None:
		""" Write `pick_sides` + the two tally helpers: the defenders are whoever spawns next to the sites. """
		ns, version, key = variant.ns, variant.version, variant.key

		## Whoever spawns closest to the bomb sites defends: a fixed Red attack put the attackers on the objective on about half of the maps.
		variant.sub("pick_sides", f"""
# Per site, which team owns the nearest spawn.
scoreboard players set #{key}_near_red {ns}.data 0
scoreboard players set #{key}_near_blue {ns}.data 0
execute as @e[tag={ns}.{key}_obj] at @s run function {ns}:v{version}/multiplayer/gamemodes/{key}/tally_site

# The side that lost the tally attacks; a tie keeps Red attacking (CoD default).
scoreboard players set #{key}_attackers {ns}.data 1
execute if score #{key}_near_red {ns}.data > #{key}_near_blue {ns}.data run scoreboard players set #{key}_attackers {ns}.data 2
""")

		## Run as a bomb site, at it. General spawns are skipped: they say nothing about who holds this ground.
		variant.sub("tally_site", f"""
execute as @e[tag={ns}.spawn_point,tag=!{ns}.spawn_general,limit=1,sort=nearest] run function {ns}:v{version}/multiplayer/gamemodes/{key}/tally_site_spawn
""")

		variant.sub("tally_site_spawn", f"""
execute if entity @s[tag={ns}.spawn_red] run scoreboard players add #{key}_near_red {ns}.data 1
execute if entity @s[tag={ns}.spawn_blue] run scoreboard players add #{key}_near_blue {ns}.data 1
""")

	@staticmethod
	def write_block_restore() -> None:
		""" Write `restore_blocks`, which puts the saved blocks of every site back, block data included.

		The records live in storage, so they outlive a restart and do not need the site markers to be loaded.
		"""
		ns: str = Mem.ctx.project_id
		version: str = Mem.ctx.project_version
		path: str = "multiplayer/gamemodes/bomb"

		write_load_file(f"execute in minecraft:overworld run forceload add {BACKUP_X} {BACKUP_Z}")

		# Last saved first, so two sites sharing a block end on the one of the map.
		write_versioned_function(f"{path}/restore_blocks", f"""
execute unless data storage {ns}:multiplayer site_backups[0] run return 0
data modify storage {ns}:temp _site_backup set from storage {ns}:multiplayer site_backups[-1]
function {ns}:v{version}/{path}/restore_block with storage {ns}:temp _site_backup
data remove storage {ns}:multiplayer site_backups[-1]
function {ns}:v{version}/{path}/restore_blocks
""")
		write_versioned_function(f"{path}/restore_block", f"""
$execute positioned $(x) $(y) $(z) run clone from minecraft:overworld $(slot) 310 {BACKUP_Z} $(slot) 311 {BACKUP_Z} to $(dimension) ~ ~ ~ strict
$execute if data storage {ns}:temp _site_backup{{added:1b}} in $(dimension) positioned $(x) $(y) $(z) run forceload remove ~ ~
""")

