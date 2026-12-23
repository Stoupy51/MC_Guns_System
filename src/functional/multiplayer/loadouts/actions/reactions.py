""" Favouriting and liking a loadout: a second click takes either back. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import TRIG_FAVORITE_BASE, TRIG_LIKE_BASE
from .target import target_lines


# Functions
def write_loadout_reactions() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	for name, trigger, seen_list, counter in (
		("toggle_favorite", TRIG_FAVORITE_BASE, "favorites", "favorites_count"),
		("like", TRIG_LIKE_BASE, "liked", "likes"),
	):
		write_versioned_function(f"multiplayer/custom/{name}", f"""
{target_lines(trigger, own=False)}
data modify storage {ns}:temp _target merge value {{list:"{seen_list}",counter:"{counter}"}}
function {ns}:v{version}/multiplayer/custom/react with storage {ns}:temp _target
function {ns}:v{version}/multiplayer/custom/card
""")

	## $(list) is the player's list remembering the reaction, $(counter) the loadout's total.
	write_versioned_function("multiplayer/custom/react", f"""
$execute store success score #reacted {ns}.data run data remove storage {ns}:multiplayer player_data[{{pid:$(pid)}}].$(list)[{{id:$(id)}}]
$execute if score #reacted {ns}.data matches 0 run data modify storage {ns}:multiplayer player_data[{{pid:$(pid)}}].$(list) append value {{id:$(id)}}

$execute store result score #count {ns}.data run data get storage {ns}:multiplayer custom_loadouts[{{id:$(id)}}].$(counter)
execute if score #reacted {ns}.data matches 0 run scoreboard players add #count {ns}.data 1
execute if score #reacted {ns}.data matches 1 if score #count {ns}.data matches 1.. run scoreboard players remove #count {ns}.data 1
$execute store result storage {ns}:multiplayer custom_loadouts[{{id:$(id)}}].$(counter) int 1 run scoreboard players get #count {ns}.data
""")

