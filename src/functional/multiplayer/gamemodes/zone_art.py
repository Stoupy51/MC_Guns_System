""" The drawings of the zones: the shapes laid on the ground, the badge above them, and the letters of the locator bar.

All are white, for the game to tint them in the shade of the zone.
"""
# Imports
from collections.abc import Callable
from dataclasses import dataclass

import numpy as np
from numpy.typing import NDArray
from PIL import Image, ImageDraw

# Constants
SHAPE_PIXELS: int = 256
""" Side of a shape's texture, the largest a glyph allows. """
SMOOTHING: int = 4
""" The shapes are drawn this many times larger, then scaled down. """
BADGE_PIXELS: int = 128
DASHES_DISTANCE: float = 0.81
""" From the center, 1 being the border. The halo ends there, since the game drops any pixel under a tenth of opacity. """
LETTERS: dict[str, str] = {
	"A": ".###. #...# ##### #...# #...# #...# #...#",
	"B": "####. #...# ####. #...# #...# #...# ####.",
	"C": ".###. #...# #.... #.... #.... #...# .###.",
	"D": "####. #...# #...# #...# #...# #...# ####.",
	"E": "##### #.... ###.. #.... #.... #.... #####",
}
""" The letters a map's zones take in order, as rows of pixels. """

type Plane = NDArray[np.float64]


# Classes
@dataclass(frozen=True)
class ZoneShape:
	""" A character of the font `<ns>:zones`. """
	name: str
	char: str
	draw: Callable[[], Image.Image]


# Functions
def draw_ring() -> Image.Image:
	""" A circle, bolder on its four sides. """
	x, y = plane()
	angle: Plane = np.degrees(np.arctan2(y, x))
	return outline(np.hypot(x, y), bold=np.abs((angle + 45) % 90 - 45) < 14, fill=0)


def draw_dashes() -> Image.Image:
	""" The thin inner circle of a ring, apart since it turns. """
	x, y = plane()
	dash: Plane = np.degrees(np.arctan2(y, x)) % 15
	return to_image(np.where((np.abs(np.hypot(x, y) - DASHES_DISTANCE) < 0.01) & (dash < 8), 0.8, 0))


def draw_disc() -> Image.Image:
	""" What fills a ring during a capture. """
	x, y = plane()
	return outline(np.hypot(x, y), bold=False, fill=0.25)


def draw_square() -> Image.Image:
	""" A square, bolder in its corners. """
	x, y = np.abs(plane())
	return outline(np.maximum(x, y), bold=np.minimum(x, y) > 0.68, fill=0.14)


def outline(distance: Plane, bold: NDArray[np.bool_] | bool, fill: float) -> Image.Image:
	""" A bright rim, with a halo fading from it towards the center.

	Args:
		distance: 0 at the center, 1 at the border.
		bold:     Where the rim is thicker.
		fill:     Opacity left at the center.
	"""
	halo: Plane = np.maximum(fill, 0.45 * np.clip((distance - 0.65) / 0.35, 0, 1) ** 2)
	rim: NDArray[np.bool_] = (distance > 0.97) | (bold & (distance > 0.935))
	return to_image(np.where(distance < 0.995, np.where(rim, 1, halo), 0))


def plane() -> tuple[Plane, Plane]:
	""" The x and the y of every pixel, from -1 to 1. """
	side: int = SHAPE_PIXELS * SMOOTHING
	axis: Plane = (np.arange(side) + 0.5) / side * 2 - 1
	x, y = np.meshgrid(axis, axis)
	return x, y


def to_image(opacity: Plane) -> Image.Image:
	alpha: Image.Image = Image.fromarray((opacity * 255).astype(np.uint8)).resize((SHAPE_PIXELS, SHAPE_PIXELS), Image.Resampling.BOX)
	# The game measures a glyph up to its last column that is not empty, then centers it on that width.
	alpha.putpixel((SHAPE_PIXELS - 1, 0), 1)
	image: Image.Image = Image.new("RGBA", alpha.size, (255, 255, 255, 0))
	image.putalpha(alpha)
	return image


def draw_badge(rows: str) -> Image.Image:
	""" A letter in a ring, over a dark disc that keeps it readable against the sky. """
	side: int = BADGE_PIXELS * SMOOTHING
	image: Image.Image = Image.new("RGBA", (side, side))
	draw: ImageDraw.ImageDraw = ImageDraw.Draw(image)
	for border, color in ((0, (255, 255, 255, 255)), (26, (0, 0, 0, 0)), (48, (0, 0, 0, 160))):
		draw.ellipse((border, border, side - 1 - border, side - 1 - border), fill=color)

	pixel: int = 38
	left, top = (side - 5 * pixel) // 2, (side - 7 * pixel) // 2
	for y, row in enumerate(rows.split()):
		for x, mark in enumerate(row):
			if mark == "#":
				corner: tuple[int, int] = (left + x * pixel, top + y * pixel)
				draw.rectangle((*corner, corner[0] + pixel - 1, corner[1] + pixel - 1), fill=(255, 255, 255, 255))
	return image.resize((BADGE_PIXELS, BADGE_PIXELS), Image.Resampling.BOX)


def draw_letter(rows: str) -> Image.Image:
	""" A black letter on a white badge of 9 pixels, the size of a dot on the locator bar. """
	image: Image.Image = Image.new("RGBA", (9, 9))
	ImageDraw.Draw(image).rounded_rectangle((0, 0, 8, 8), radius=1, fill=(255, 255, 255, 255))
	for y, row in enumerate(rows.split(), start=1):
		for x, pixel in enumerate(row, start=2):
			if pixel == "#":
				image.putpixel((x, y), (0, 0, 0, 255))
	return image


RING: ZoneShape = ZoneShape(name="ring", char="A", draw=draw_ring)
DASHES: ZoneShape = ZoneShape(name="dashes", char="B", draw=draw_dashes)
DISC: ZoneShape = ZoneShape(name="disc", char="C", draw=draw_disc)
SQUARE: ZoneShape = ZoneShape(name="square", char="D", draw=draw_square)

