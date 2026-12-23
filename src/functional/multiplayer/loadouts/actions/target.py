""" Finding the loadout a trigger names, and whether the player who sent it may act on it. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....helpers import MGS_TAG


# Functions
def write_loadout_target() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## The loadout of id $(id) goes to {ns}:temp _loadout, absent when none has it.
	write_versioned_function("multiplayer/custom/find", f"""
data remove storage {ns}:temp _loadout
$data modify storage {ns}:temp _loadout set from storage {ns}:multiplayer custom_loadouts[{{id:$(id)}}]
""")

	## Run as the player, $(base) being the first value of the trigger's block. Gives 2 for a loadout of theirs, 1 for a public one, and 0 with a message otherwise.
	## _target keeps the loadout's id and the player's pid for the macros that follow.
	write_versioned_function("multiplayer/custom/target", f"""
scoreboard players operation #loadout_id {ns}.data = @s {ns}.player.config
$scoreboard players remove #loadout_id {ns}.data $(base)
execute store result storage {ns}:temp _target.id int 1 run scoreboard players get #loadout_id {ns}.data
execute store result storage {ns}:temp _target.pid int 1 run scoreboard players get @s {ns}.mp.pid
function {ns}:v{version}/multiplayer/custom/find with storage {ns}:temp _target

execute store result score #entry_owner {ns}.data run data get storage {ns}:temp _loadout.owner_pid
execute if data storage {ns}:temp _loadout if score #entry_owner {ns}.data = @s {ns}.mp.pid run return 2
execute if data storage {ns}:temp _loadout{{public:1b}} run return 1
tellraw @s [{MGS_TAG},{{"text":"This loadout is gone or private.","color":"red"}}]
return fail
""")


def target_lines(trigger_base: int, *, own: bool) -> str:
	""" Lines opening an action: they find the loadout the trigger names, and stop there when the player may not act on it.

	Args:
		own: Whether only its author may.
	"""
	ns: str = Mem.ctx.project_id
	return f"""
execute store result score #access {ns}.data run function {ns}:v{Mem.ctx.project_version}/multiplayer/custom/target {{base:{trigger_base}}}
execute unless score #access {ns}.data matches {"2" if own else "1.."} run return fail
""".strip()

