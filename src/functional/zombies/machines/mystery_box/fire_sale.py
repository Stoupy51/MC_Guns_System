""" The Fire Sale: every spot becomes a real box, then the temp ones vanish in lightning. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....core.feedback import ZombiesFeedback
from .shared import INTERACTION_LIFT


# Functions
def write_fire_sale() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# Make every position usable, spawn temporary boxes.
	write_versioned_function("zombies/mystery_box/fire_sale_start", f"""
tag @e[tag={ns}.mystery_box_pos] add {ns}.mb_fs_active

# The inactive spots become real boxes, so their grayed crates go.
kill @e[tag={ns}.mb_disabled]

# Before summoning the boxes: a hidden interaction entity sits 512 blocks under its spot, and the chests are summoned `at @s`.
function {ns}:v{version}/zombies/mystery_box/sync_interaction_visibility
function {ns}:v{version}/zombies/mystery_box/summon_sale_boxes
""")
	## A spot may still hold the box of the sale before.
	write_versioned_function("zombies/mystery_box/summon_sale_boxes", f"""
execute as @e[tag={ns}.mystery_box_pos,tag=!{ns}.mystery_box_active] at @s unless entity @e[tag={ns}.mb_presence,distance=..3] positioned ~ ~-{INTERACTION_LIFT} ~ run function {ns}:v{version}/zombies/mystery_box/summon_sale_box
""")
	write_versioned_function("zombies/mystery_box/summon_sale_box", f"""
function {ns}:v{version}/zombies/mystery_box/summon_presence {{extra_tags:',"{ns}.mb_temp"'}}
{ZombiesFeedback.zb_sound('box_land')}
""")

	write_versioned_function("zombies/mystery_box/fire_sale_end", f"""
tag @e[tag={ns}.mb_fs_active] remove {ns}.mb_fs_active
# Boxes with a pull in progress stay reachable, so buyers can still collect.
function {ns}:v{version}/zombies/mystery_box/sync_interaction_visibility
function {ns}:v{version}/zombies/mystery_box/fire_sale_cleanup
""")
	## A box in use waits for the end of its pull, which runs this again (reset_one).
	write_versioned_function("zombies/mystery_box/fire_sale_cleanup", f"""
execute if score #zb_fire_sale_timer {ns}.data matches 1.. run return fail
execute as @e[tag={ns}.mb_temp,tag={ns}.mb_base] at @s unless entity @e[tag={ns}.mb_display,distance=..3] run function {ns}:v{version}/zombies/mystery_box/sale_box_vanish
function {ns}:v{version}/zombies/mystery_box/refresh_disabled
""")
	## Run at the centre of the box.
	write_versioned_function("zombies/mystery_box/sale_box_vanish", f"""
kill @e[tag={ns}.mb_temp,distance=..3]
function {ns}:v{version}/zombies/mystery_box/lightning
{ZombiesFeedback.zb_sound('box_land')}
""")

