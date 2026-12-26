""" How the power-ups look: the model of the drop, and a glyph for the boss bars, the chat and the menus. """
# Imports
from pathlib import Path

from stewbeet import Font, ItemModel, Language, Mem, Model, Texture, set_json_encoder

from .....config.stats.items import ItemBuilder
from .types import POWERUP_TYPES

# Constants
GLYPH_HEIGHT: int = 8
FIRST_CHAR: int = 0xE000
""" Start of the private use area. """


# Functions
def write_powerup_icons() -> None:
	""" Write the model of every power-up, painted by `powerup_models/<id>.png`, and its glyph from `powerup/<id>.png`. """
	ns: str = Mem.ctx.project_id
	folder: Path = Path(Mem.ctx.meta["stewbeet"]["textures_folder"])
	language: Language = Mem.ctx.assets.languages.setdefault("minecraft:en_us", Language({}))
	font: Font = Mem.ctx.assets.fonts.setdefault(f"{ns}:powerups", Font({"providers": []}))

	for index, pu_id in enumerate(POWERUP_TYPES):
		path: str = f"item/powerup/{pu_id}"
		Mem.ctx.assets[ns].textures[path] = Texture(source_path=folder / f"powerup_models/{pu_id}.png")
		Mem.ctx.assets[ns].models[path] = set_json_encoder(Model(ItemBuilder.load_model(ItemBuilder.get_model_path(f"powerup_{pu_id}"))), max_level=2)
		Mem.ctx.assets[ns].item_models[f"powerup/{pu_id}"] = set_json_encoder(ItemModel({"model": {"type": "minecraft:model", "model": f"{ns}:{path}"}}))

		glyph: str = f"font/powerup/{pu_id}"
		char: str = chr(FIRST_CHAR + index)
		Mem.ctx.assets[ns].textures[glyph] = Texture(source_path=folder / f"powerup/{pu_id}.png")
		language.data[f"{ns}.powerup.{pu_id}"] = char
		font.data["providers"].append({"type": "bitmap", "file": f"{ns}:{glyph}.png", "height": GLYPH_HEIGHT, "ascent": GLYPH_HEIGHT, "chars": [char]})


def icon(pu_id: str) -> str:
	""" Text component of a power-up's icon, or of nothing on a client without the resource pack. """
	ns: str = Mem.ctx.project_id
	return f'{{"translate":"{ns}.powerup.{pu_id}","fallback":"","font":"{ns}:powerups","color":"white","shadow_color":0}}'

