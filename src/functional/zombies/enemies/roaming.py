""" Shared primitives for "roaming" machines: placeables existing at several map positions that keep
only ONE active at a time and travel after a few uses.

The Mystery Box (mystery_box.py) and Der Wunderfizz (wunderfizz.py) each keep their own move
animation but share the teddy bear, the ±512 interaction hide/show trick, and the
"should this use move the box?" roll. The bear and the grayed-out disabled models live in src/database/items.py.
"""
# Imports
from stewbeet import Mem, write_versioned_function


# Functions
def generate_roaming() -> None:
	ns: str = Mem.ctx.project_id

	# Exactly 512 blocks, so the real position stays exact; a hidden entity cannot be clicked or eat a gun click.
	write_versioned_function("zombies/roaming/interaction_hide", f"""
tp @s ~ ~-512 ~
tag @s add {ns}.roam_hidden
""")
	write_versioned_function("zombies/roaming/interaction_show", f"""
tp @s ~ ~512 ~
tag @s remove {ns}.roam_hidden
""")

	# 1 in 3 once #roam_uses reaches #roam_threshold, into #roam_will_move. The caller sets both, adds its own gates
	# and resets its counter on a move.
	write_versioned_function("zombies/roaming/roll_move", f"""
scoreboard players set #roam_will_move {ns}.data 0
execute if score #roam_uses {ns}.data >= #roam_threshold {ns}.data store result score #roam_move_roll {ns}.data run random value 0..2
execute if score #roam_uses {ns}.data >= #roam_threshold {ns}.data if score #roam_move_roll {ns}.data matches 0 run scoreboard players set #roam_will_move {ns}.data 1
""")

