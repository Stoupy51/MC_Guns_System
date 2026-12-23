""" Beet plugin entry point, run just before the build is finalized (zip, headers, lang, ...). """
# Imports
from pathlib import Path

from stewbeet import Context, official_lib_used

from .functional.core import main as main_core
from .functional.helpers.pictures import write_pictures
from .functional.lobby import main as main_lobby
from .functional.main import main as main_datapack
from .functional.map_editor import generate_map_editor
from .functional.missions import main as main_missions
from .functional.mob_ai import main as main_mob_ai
from .functional.multiplayer import main as main_multiplayer
from .functional.player_config import main as main_player_config
from .functional.progression import generate_progression
from .functional.shaders import main as main_shaders
from .functional.stamina import main as main_stamina
from .functional.stats import generate_stats
from .functional.weapon import main as main_weapon
from .functional.zombies import main as main_zombies


# Functions
def beet_default(ctx: Context) -> None:
	ns: str = ctx.project_id

	main_datapack()
	main_shaders()
	main_weapon()
	main_player_config()
	main_stamina()
	main_mob_ai()
	main_core()            # Bounds, teleport, maps, commands, spawning
	generate_progression()  # Shared XP curve; both modes' award sites depend on it existing
	main_zombies()
	main_multiplayer()
	main_missions()
	generate_stats()        # After the three modes: it appends to their award functions and end-of-game tags
	generate_map_editor()  # Generic across all three modes
	main_lobby()
	official_lib_used("bs.dump")

	# 3D renders, excluding _zoom variants
	from stewbeet import Item, Mem
	from stewbeet.core.utils.fonts.item_images import generate_all_iso_renders  # pyright: ignore[reportMissingTypeStubs]
	[Item.from_id(x).components.pop("item_model", None) for x in Mem.definitions if x.endswith("_zoom")]
	iso_renders_cache: str = f"{Mem.ctx.directory}/iso_renders"
	generate_all_iso_renders(ignore_vanilla=True, ignore_painting=True)
	write_pictures(Path(iso_renders_cache) / ns)

	# all_items.png showcase grid; _zoom/_empty have no iso render so they are excluded
	from PIL import Image
	from stewbeet.plugins.ingame_manual.paths import template_path  # pyright: ignore[reportMissingTypeStubs]
	from stewbeet.plugins.ingame_manual.showcase import generate_showcase_images  # pyright: ignore[reportMissingTypeStubs]
	simple_case: Image.Image = Image.open(template_path("simple_case_no_border.png"))
	showcase_items: list[str] = [
		x for x in Mem.definitions
		if not x.endswith(("_zoom", "_empty")) and Item.from_id(x).components.get("item_model", "").startswith(f"{ns}:")
	]
	generate_showcase_images(2, {}, simple_case, iso_renders_cache, all_items=showcase_items)

