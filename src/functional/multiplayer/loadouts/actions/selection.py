""" Selecting a custom loadout and deleting one you own. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import TRIG_DELETE_BASE, TRIG_SELECT_BASE
from ....helpers import MGS_TAG
from .target import target_lines


# Functions
def write_loadout_selection() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_versioned_function("multiplayer/custom/select", f"""
{target_lines(TRIG_SELECT_BASE, own=False)}
execute store result storage {ns}:temp _loadout.class int 1 run scoreboard players operation #loadout_id {ns}.data *= #minus_one {ns}.data
function {ns}:v{version}/multiplayer/choose_class with storage {ns}:temp _loadout
""")

	write_versioned_function("multiplayer/custom/delete", f"""
{target_lines(TRIG_DELETE_BASE, own=True)}
function {ns}:v{version}/multiplayer/custom/delete_entry with storage {ns}:temp _target

# Other players still using it are sorted out at their next spawn (see replace_lost_class).
execute if score @s {ns}.mp.default = #loadout_id {ns}.data run scoreboard players set @s {ns}.mp.default 0
scoreboard players operation #loadout_id {ns}.data *= #minus_one {ns}.data
execute if score @s {ns}.mp.class = #loadout_id {ns}.data run scoreboard players set @s {ns}.mp.class 0

tellraw @s ["",{MGS_TAG},{{"text":"Loadout deleted","color":"red"}}]
function {ns}:v{version}/multiplayer/my_loadouts/browse
""")
	write_versioned_function("multiplayer/custom/delete_entry", f"$data remove storage {ns}:multiplayer custom_loadouts[{{id:$(id)}}]")

