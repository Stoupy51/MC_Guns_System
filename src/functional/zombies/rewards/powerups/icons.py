""" The power-up icons: a glowing model for the drop, and glyphs for the boss bars, the chat and the menus. """
# Imports
from itertools import groupby
from pathlib import Path

from PIL import Image
from stewbeet import Font, ItemModel, JsonDict, Language, Mem, Model, Texture, set_json_encoder

from .types import POWERUP_TYPES

# Constants
SIZE: int = 16
FIRST_CHAR: int = 0xE000
""" Start of the private use area. """


# Functions
def write_powerup_icons() -> None:
	""" Write the model and the glyph of every power-up from `powerup/<id>.png` in the textures folder. """
	ns: str = Mem.ctx.project_id
	folder: Path = Path(Mem.ctx.meta["stewbeet"]["textures_folder"]) / "powerup"
	language: Language = Mem.ctx.assets.languages.setdefault("minecraft:en_us", Language({}))
	font: Font = Mem.ctx.assets.fonts.setdefault(f"{ns}:powerups", Font({"providers": []}))

	for index, pu_id in enumerate(POWERUP_TYPES):
		with Image.open(folder / f"{pu_id}.png") as opened:
			image: Image.Image = opened.convert("RGBA")
		path: str = f"item/powerup/{pu_id}"
		Mem.ctx.assets[ns].textures[path] = Texture(image)
		Mem.ctx.assets[ns].models[path] = set_json_encoder(Model(glowing_model(image, f"{ns}:{path}")), max_level=2)
		Mem.ctx.assets[ns].item_models[f"powerup/{pu_id}"] = set_json_encoder(ItemModel({"model": {"type": "minecraft:model", "model": f"{ns}:{path}"}}))

		char: str = chr(FIRST_CHAR + index)
		language.data[f"{ns}.powerup.{pu_id}"] = char
		font.data["providers"].append({"type": "bitmap", "file": f"{ns}:{path}.png", "height": SIZE // 2, "ascent": SIZE // 2, "chars": [char]})


def icon(pu_id: str) -> str:
	""" Text component of a power-up's icon, or of nothing on a client without the resource pack. """
	ns: str = Mem.ctx.project_id
	return f'{{"translate":"{ns}.powerup.{pu_id}","fallback":"","font":"{ns}:powerups","color":"white","shadow_color":0}}'


def glowing_model(image: Image.Image, texture: str) -> JsonDict:
	""" A sprite two pixels thick, as bright in the dark as in daylight: one box per run of opaque pixels in a row. """
	elements: list[JsonDict] = []
	for y in range(SIZE):
		for opaque, run in groupby(range(SIZE), key=lambda x, y=y: image.getchannel("A").getpixel((x, y)) != 0):
			if not opaque:
				continue

			columns: list[int] = list(run)
			left, right = columns[0], columns[-1] + 1
			front: list[int] = [left, y, right, y + 1]
			uvs: dict[str, list[int]] = {
				"south": front, "north": [right, y, left, y + 1], "up": front, "down": front,
				"west": [left, y, left + 1, y + 1], "east": [right - 1, y, right, y + 1],
			}
			elements.append({
				"from": [left, SIZE - 1 - y, 7], "to": [right, SIZE - y, 9], "shade": False, "light_emission": 15,
				"faces": {side: {"uv": uv, "texture": "#icon"} for side, uv in uvs.items()},
			})

	return {
		"textures": {"icon": texture, "particle": texture},
		"gui_light": "front",
		"elements": elements,
		"display": {"ground": {"translation": [0, 3, 0], "scale": [0.9, 0.9, 0.9]}},
	}

