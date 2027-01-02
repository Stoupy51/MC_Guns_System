""" The places of a map the locator bar leads to: the power switch until it is on, then the Pack-a-Punch, and the Mystery Box wherever it stands. """
# Imports
from stewbeet import Mem, Texture, write_versioned_function

from ...helpers.locator_bar import summon_on_locator_bar, write_locator_icon


# Functions
def generate_zombies_waypoints() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## Run at the switch, at the machine and at the active box.
	textures_folder: str = Mem.ctx.meta.get("stewbeet", {}).get("textures_folder", "")
	for name in ("power", "pack_a_punch", "mystery_box"):
		write_locator_icon(name, Texture(source_path=f"{textures_folder}/locator_bar/{name}.png"))
		write_versioned_function(f"zombies/waypoints/{name}", summon_on_locator_bar(
			"~ ~ ~", f'"{ns}.{name}_waypoint","{ns}.zombies_entity"', f"{ns}:{name}", "FFFFFF",
		))
	write_versioned_function("zombies/waypoints/mystery_box", f"""
kill @e[type=minecraft:armor_stand,tag={ns}.mystery_box_waypoint]
""", prepend=True)

	## A Pack-a-Punch that needs the power is no goal before.
	write_versioned_function("zombies/power/turn_on", f"""
kill @e[type=minecraft:armor_stand,tag={ns}.power_waypoint]
execute as @e[type=minecraft:interaction,tag={ns}.pap_machine,scores={{{ns}.zb.pap.power=1}}] at @s run function {ns}:v{version}/zombies/waypoints/pack_a_punch
""")

