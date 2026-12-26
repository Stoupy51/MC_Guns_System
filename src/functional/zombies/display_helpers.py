""" Shared helpers for the item displays of machines: summoning them, and darkening those that wait for the power.

Used by perks, PAP, and any other zombies machine system.
"""
# Imports
from stewbeet import Mem, write_versioned_function

# Constants
DIM: str = "{sky:0,block:1}"
""" Brightness of a machine without the power it needs. At 0, nobody could find it in the night of a game. """


# Functions
def generate_display_helpers() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# Run as the entity, at it. $(tag), $(item_id), $(item_model), $(yaw).
	write_versioned_function("zombies/display/summon_machine_display", f"""
$summon minecraft:item_display ~ ~1.0 ~ {{Rotation:[$(yaw)f,0f],Tags:["$(tag)","{ns}.zombies_entity"],item_display:"fixed",billboard:"fixed",item:{{id:"$(item_id)",count:1,components:{{"minecraft:item_model":"$(item_model)"}}}},transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.25f,1.25f,1.25f]}}}}
""")

	# Run as the new display of a machine that needs the power, always off when a game starts. $(item_model), $(unlit_model).
	write_versioned_function("zombies/display/await_power", f"""
$data modify entity @s item.components."minecraft:custom_data".{ns} set value {{lit_model:"$(item_model)",unlit_model:"$(unlit_model)"}}
function {ns}:v{version}/zombies/display/dim
""")

	# Brightness never dims a face with a light_emission of its own, hence the model without lights.
	write_versioned_function("zombies/display/dim", f"""
data modify entity @s item.components."minecraft:item_model" set from entity @s item.components."minecraft:custom_data".{ns}.unlit_model
data modify entity @s brightness set value {DIM}
tag @s add {ns}.unpowered
""")

	write_versioned_function("zombies/display/light", f"""
data modify entity @s item.components."minecraft:item_model" set from entity @s item.components."minecraft:custom_data".{ns}.lit_model
data remove entity @s brightness
tag @s remove {ns}.unpowered
""")

