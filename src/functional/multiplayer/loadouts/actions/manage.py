""" Public/private visibility, the default loadout and re-opening one in the editor. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.catalogs import TRIG_EDIT_BASE, TRIG_SET_DEFAULT_BASE, TRIG_TOGGLE_VIS_BASE
from ....helpers import MGS_TAG
from .target import target_lines


# Functions
def write_loadout_management() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_versioned_function("multiplayer/custom/toggle_visibility", f"""
{target_lines(TRIG_TOGGLE_VIS_BASE, own=True)}
execute store success score #pub {ns}.data unless data storage {ns}:temp _loadout{{public:1b}}
function {ns}:v{version}/multiplayer/custom/set_public with storage {ns}:temp _target
function {ns}:v{version}/multiplayer/custom/card
""")
	write_versioned_function("multiplayer/custom/set_public", f"""
$execute store result storage {ns}:multiplayer custom_loadouts[{{id:$(id)}}].public byte 1 run scoreboard players get #pub {ns}.data
""")

	## The default loadout is given when a game starts and no class was picked (see apply_class). A second click clears it.
	write_versioned_function("multiplayer/custom/set_default", f"""
{target_lines(TRIG_SET_DEFAULT_BASE, own=True)}
execute if score @s {ns}.mp.default = #loadout_id {ns}.data run scoreboard players set #loadout_id {ns}.data 0
scoreboard players operation @s {ns}.mp.default = #loadout_id {ns}.data
function {ns}:v{version}/multiplayer/custom/card
""")

	## Saving then overwrites it.
	write_versioned_function("multiplayer/custom/edit", f"""
{target_lines(TRIG_EDIT_BASE, own=True)}
scoreboard players operation @s {ns}.mp.edit_target = #loadout_id {ns}.data

# A loadout saved before editor_state cannot be pre-filled.
function {ns}:v{version}/multiplayer/editor/init_state
execute unless data storage {ns}:temp _loadout.editor_state run tellraw @s [{MGS_TAG},{{"text":"This loadout predates editing support. Rebuild it from scratch (saving still overwrites it).","color":"yellow"}}]
data modify storage {ns}:temp editor set from storage {ns}:temp _loadout.editor_state

function {ns}:v{version}/multiplayer/editor/hub
""")

