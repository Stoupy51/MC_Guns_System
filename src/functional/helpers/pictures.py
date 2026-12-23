""" The guns, knives and grenades as font glyphs, to show them in the menus, on the HUD and in the chat.

A glyph is a side view cut from the item's inventory render, which tilts guns and knives by 45 degrees.
The key `<ns>.picture.<item id>` translates to its character, so a macro shows any item from its id alone.
With `cell.` before the id, it comes in the middle of a column.
"""
# Imports
from collections.abc import Callable
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from functools import partial
from io import BytesIO
from pathlib import Path

from PIL import Image, ImageEnhance, ImageFilter
from stewbeet import Font, Language, Mem, Texture

from ...config.catalogs import CAMO_VARIANTS, GRENADE_TYPES, PRIMARY_WEAPONS, SCOPE_VARIANTS, SECONDARY_WEAPONS
from .table import at_left, blank_text, text_width

# Constants
TEXTURE_SCALE: int = 6
""" Texture pixels per GUI pixel. """
SMOOTHING: ImageFilter.Filter = ImageFilter.BoxBlur(1)
""" Averages 3 by 3 pixels, the only one of which the game keeps at a GUI scale of 2: unsmoothed, a picture comes out jagged. """

FIRST_CHAR: int = 0xE000
""" Start of the private use area, whose characters no other text holds. """

KNIVES: tuple[str, ...] = ("combat_knife", "bowie_knife", "galvaknuckles", "sickle")
KNIFE_WIDTH: float = 0.55
""" Share of the box a knife may span: about as long as a pistol, a rifle taking it all. """
GRENADES: tuple[str, ...] = (*(grenade.item_id for grenade in GRENADE_TYPES if grenade.item_id), "web_grenade", "monkey_bomb")
""" Their renders stand upright. """


# Classes
@dataclass(frozen=True)
class PictureFont:
	""" One way of drawing the pictures, as a font of the pack. """
	name: str
	width: int
	height: int
	""" Box a picture is fitted in, in screen pixels. """
	ascent: int
	draw: Callable[[Image.Image], Image.Image]

	def component(self, item_id: str) -> str:
		""" SNBT showing an item, or nothing on a client without the resource pack.

		Args:
			item_id: Without namespace; may be a macro variable, like `$(primary_full)`.
		"""
		ns: str = Mem.ctx.project_id
		return f'{{"translate":"{ns}.picture.{item_id}","fallback":"","font":"{ns}:{self.name}","color":"white","shadow_color":[0,0,0,0]}}'


@dataclass(frozen=True)
class Sheet:
	""" One item's texture in a font. """
	font: PictureFont
	base: str
	grid: list[list[str]]
	""" Item ids, a row per camo and a column per scope. """


# Functions
def picture_cell(item_id: str) -> str:
	""" SNBT of a picture in a column, `GUN_CELL` pixels wide for a gun or a knife and `GRENADE_CELL` for a grenade. """
	return PICTURES.component(f"cell.{item_id}")


def picture_labels(names: dict[str, str]) -> dict[str, str]:
	""" SNBT of the buttons of a list by item id, the pictures in one column and the names in the next.

	Args:
		names: Of the items by id. An id may be a macro variable, a name may not: the longest one sets the width.
	"""
	width: int = max(map(text_width, names.values()))
	return {item_id: f'["",{picture_cell(item_id)}," ",{at_left(f'{{text:"{name}"}}', width)}]' for item_id, name in names.items()}


def draw_outlined(view: Image.Image) -> Image.Image:
	""" With a thin black outline and lighter shadows, which show the parts of a black gun. """
	alpha: Image.Image = view.getchannel("A")
	lighter: Image.Image = view.convert("RGB").point([round(255 * (value / 255) ** 0.62) for value in range(256)] * 3)
	lighter = ImageEnhance.Color(lighter).enhance(1.2)
	lighter.putalpha(alpha)

	result: Image.Image = Image.new("RGBA", view.size)
	result.putalpha(alpha.point([255 * (value > 110) for value in range(256)]).filter(ImageFilter.MaxFilter(7)))
	result.alpha_composite(lighter)
	return result


def draw_silhouette(view: Image.Image) -> Image.Image:
	""" White with only a hint of shading, so the text color tints it. """
	shade: Image.Image = ImageEnhance.Contrast(view.convert("L")).enhance(1.4).point([175 + value * 80 // 255 for value in range(256)])
	return Image.merge("RGBA", (shade, shade, shade, view.getchannel("A")))


PICTURES: PictureFont = PictureFont(name="pictures", width=42, height=13, ascent=9, draw=draw_outlined)
""" In colour with every scope and camo. A button leaves 3 pixels above and below. """
KILL_ICONS: PictureFont = PictureFont(name="kill_icons", width=30, height=9, ascent=8, draw=draw_silhouette)
""" White silhouettes of the bare items, the height of a line of chat. """
GUN_CELL: int = PICTURES.width + 1
GRENADE_CELL: int = PICTURES.height + 1
""" Width of the columns `picture_cell` fills. """


def write_pictures(renders: Path) -> None:
	""" Write both fonts and the names of their characters.

	Args:
		renders: Folder holding `<item id>.png` for every item of the pack.
	"""
	ns: str = Mem.ctx.project_id
	sheets: list[Sheet] = []
	for base in (*(weapon.item_id for weapon in (*PRIMARY_WEAPONS, *SECONDARY_WEAPONS)), *KNIVES, *GRENADES):
		camos: list[str] = [camo.suffix for camo in CAMO_VARIANTS if (renders / f"{base}{camo.suffix}.png").exists()]
		sheets.append(Sheet(font=PICTURES, base=base, grid=[[f"{base}{scope}{camo}" for scope in SCOPE_VARIANTS.get(base, ("",))] for camo in camos]))
		sheets.append(Sheet(font=KILL_ICONS, base=base, grid=[[base]]))

	item_ids: list[str] = list(dict.fromkeys(item_id for sheet in sheets for row in sheet.grid for item_id in row))
	chars: dict[str, str] = {item_id: chr(FIRST_CHAR + index) for index, item_id in enumerate(item_ids)}
	texts: dict[str, str] = chars.copy()

	with ThreadPoolExecutor() as pool:
		textures: list[bytes] = list(pool.map(partial(draw_sheet, renders=renders), sheets))
	for sheet, texture in zip(sheets, textures, strict=True):
		path: str = f"font/{sheet.font.name}/{sheet.base}"
		Mem.ctx.assets[ns].textures[path] = Texture(texture)
		Mem.ctx.assets.fonts.setdefault(f"{ns}:{sheet.font.name}", Font({"providers": [{"type": "reference", "id": f"{ns}:blanks"}]})).data["providers"].append({
			"type": "bitmap", "file": f"{ns}:{path}.png", "height": sheet.font.height, "ascent": sheet.font.ascent,
			"chars": ["".join(chars[item_id] for item_id in row) for row in sheet.grid],
		})
		if sheet.font is PICTURES:
			texts |= {f"cell.{item_id}": blanks.format(chars[item_id]) for item_id, blanks in side_blanks(sheet, texture).items()}

	Mem.ctx.assets.languages.setdefault("minecraft:en_us", Language({})).data.update({f"{ns}.picture.{key}": text for key, text in texts.items()})


def draw_sheet(sheet: Sheet, renders: Path) -> bytes:
	""" The PNG of a sheet, each picture at the largest size its cell allows, against its left side. """
	width, height = sheet.font.width * TEXTURE_SCALE, sheet.font.height * TEXTURE_SCALE
	margin: int = 4
	longest: float = width * KNIFE_WIDTH if sheet.base in KNIVES else width
	image: Image.Image = Image.new("RGBA", (width * len(sheet.grid[0]), height * len(sheet.grid)))
	for row, item_ids in enumerate(sheet.grid):
		for column, item_id in enumerate(item_ids):
			view: Image.Image = side_view(renders / f"{item_id}.png", tilted=sheet.base not in GRENADES)
			scale: float = min((longest - 2 * margin) / view.width, (height - 2 * margin) / view.height)
			view = view.resize((round(view.width * scale), round(view.height * scale)), Image.Resampling.LANCZOS)
			cell: Image.Image = Image.new("RGBA", (width, height))
			cell.alpha_composite(view, (margin, (height - view.height) // 2))
			image.alpha_composite(sheet.font.draw(cell).filter(SMOOTHING), (column * width, row * height))

	png: BytesIO = BytesIO()
	image.quantize(colors=256, method=Image.Quantize.FASTOCTREE).save(png, "PNG", optimize=True)
	return png.getvalue()


def side_blanks(sheet: Sheet, texture: bytes) -> dict[str, str]:
	""" What puts each picture in the middle of its column, as a format string around its character. """
	cell_width: int = GRENADE_CELL if sheet.base in GRENADES else GUN_CELL
	width, height = sheet.font.width * TEXTURE_SCALE, sheet.font.height * TEXTURE_SCALE
	with Image.open(BytesIO(texture)) as opened:
		alpha: Image.Image = opened.convert("RGBA").getchannel("A")

	result: dict[str, str] = {}
	for row, item_ids in enumerate(sheet.grid):
		for index, item_id in enumerate(item_ids):
			used, _ = alpha.crop((index * width, row * height, (index + 1) * width, (row + 1) * height)).getprojection()
			# The game's own rule: up to the last column with a visible pixel, and one pixel more.
			blanks: int = cell_width - int(0.5 + len(bytes(used).rstrip(b"\0")) / TEXTURE_SCALE) - 1
			result[item_id] = f"{blank_text(blanks // 2)}{{}}{blank_text(blanks - blanks // 2)}"
	return result


def side_view(render: Path, *, tilted: bool) -> Image.Image:
	""" An item cropped to its own size, laid flat when its render tilts it. """
	with Image.open(render) as opened:
		view: Image.Image = opened.convert("RGBA")
	if tilted:
		view = view.rotate(-45, expand=True, resample=Image.Resampling.BICUBIC)
	return view.crop(view.getbbox())

