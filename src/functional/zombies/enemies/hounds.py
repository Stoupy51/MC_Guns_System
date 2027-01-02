""" The look of the hounds: a wolf variant of burnt hide, and the flames they leave behind. """
# Imports
from stewbeet import Mem, Texture, WolfVariant, write_versioned_function


# Functions
def generate_hounds() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	textures_folder: str = Mem.ctx.meta.get("stewbeet", {}).get("textures_folder", "")
	Mem.ctx.assets[ns].textures["entity/wolf/hellhound"] = Texture(source_path=f"{textures_folder}/hellhound.png")

	# The textures leave out their folder and extension. No spawn condition: a wolf never gets it on its own.
	moods: tuple[str, ...] = ("wild", "tame", "angry")
	Mem.ctx.data[f"{ns}:hellhound"] = WolfVariant({
		"assets": dict.fromkeys(moods, f"{ns}:entity/wolf/hellhound"),
		"baby_assets": dict.fromkeys(moods, "minecraft:entity/wolf/wolf_black_baby"),
		"spawn_conditions": [],
	})

	write_versioned_function("zombies/mob/preset/wolf", f"""
data modify entity @s variant set value "{ns}:hellhound"
schedule function {ns}:v{version}/zombies/hounds/burn 2t
""")
	## Over with the last hound.
	hounds: str = f"@e[type=minecraft:wolf,tag={ns}.zombie_round]"
	write_versioned_function("zombies/hounds/burn", f"""
execute unless entity {hounds} run return 0
execute at {hounds} run particle minecraft:flame ~ ~0.8 ~ 0.3 0.3 0.3 0.02 1
execute at {hounds} run particle minecraft:smoke ~ ~1.1 ~ 0.25 0.2 0.25 0.02 1
schedule function {ns}:v{version}/zombies/hounds/burn 2t
""")

