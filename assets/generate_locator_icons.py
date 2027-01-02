""" Makes the icons of the Zombies places on the locator bar, into textures/locator_bar/, from the 3D renders of the build.

python assets/generate_locator_icons.py
"""
# Imports
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageEnhance, ImageFilter

# Constants
ASSETS: Path = Path(__file__).parent
RENDERS: Path = ASSETS.parent / "iso_renders/mgs"
SIDE: int = 54
""" The game draws an icon on 9 pixels of its interface: 6 of the texture for each. """
OUTLINE: int = 3
WORK: int = 4
""" The drawings are made this many times larger. """

type Corners = tuple[tuple[float, float], tuple[float, float], tuple[float, float]]
LID: Corners = ((47, 183), (9, 135), (246, 116))
CRATE: Corners = ((43, 131), (6, 102), (249, 84))
""" Front left, back left and front right corners of the lid in its render, and of the opening it closes in the one of the crate. """

BOLT: tuple[tuple[int, int], ...] = ((33, 1), (10, 30), (24, 30), (18, 53), (45, 20), (30, 20), (40, 1))


# Functions
def main() -> None:
	folder: Path = ASSETS / "textures/locator_bar"
	folder.mkdir(exist_ok=True)
	for name, icon in (("pack_a_punch", fit(render("pack_a_punch"))), ("mystery_box", draw_box()), ("power", draw_bolt())):
		# The game keeps one pixel out of 2 or 3, depending on the scale of the interface.
		outlined(icon).filter(ImageFilter.BoxBlur(1)).save(folder / f"{name}.png", optimize=True)


def render(name: str) -> Image.Image:
	with Image.open(RENDERS / f"{name}.png") as opened:
		return ImageEnhance.Brightness(ImageEnhance.Color(opened.convert("RGBA")).enhance(1.35)).enhance(1.25)


def fit(image: Image.Image) -> Image.Image:
	""" The drawing alone, at the bottom of an icon and as large as its outline allows. """
	image = image.crop(image.getbbox())
	scale: float = (SIDE - 2 * OUTLINE) / max(image.size)
	image = image.resize((round(image.width * scale), round(image.height * scale)), Image.Resampling.LANCZOS)
	icon: Image.Image = Image.new("RGBA", (SIDE, SIDE))
	icon.alpha_composite(image, ((SIDE - image.width) // 2, SIDE - OUTLINE - image.height))
	return icon


def draw_box() -> Image.Image:
	""" The crate under its lid, narrower than it is, and a question mark over it. """
	crate: Image.Image = render("mystery_box_base")
	# PIL wants the way back, from the picture drawn to the one read.
	back = tuple(np.linalg.solve(np.array([[x, y, 1.0] for x, y in CRATE]), np.array(LID, dtype=float)).T.ravel())
	crate.alpha_composite(render("mystery_box_lid").transform(crate.size, Image.Transform.AFFINE, back, Image.Resampling.BICUBIC))
	icon: Image.Image = fit(crate.resize((crate.width * 3 // 4, crate.height)))

	mark: Image.Image = Image.new("RGBA", (SIDE, SIDE))
	draw: ImageDraw.ImageDraw = ImageDraw.Draw(mark)
	pixel: int = 4
	for y, row in enumerate((".####.", "##..##", "....##", "...##.", "..##..", "......", "..##..")):
		for x, filled in enumerate(row):
			if filled == "#":
				corner: tuple[int, int] = (SIDE // 2 - 3 * pixel + x * pixel, OUTLINE + y * pixel)
				draw.rectangle((*corner, corner[0] + pixel - 1, corner[1] + pixel - 1), fill="#ffe14a" if y < 4 else "#ffc02e")
	icon.alpha_composite(outlined(mark))
	return icon


def draw_bolt() -> Image.Image:
	""" A bolt lit from the top left. """
	icon: Image.Image = Image.new("RGBA", (SIDE * WORK, SIDE * WORK))
	draw: ImageDraw.ImageDraw = ImageDraw.Draw(icon)
	center: float = SIDE / 2
	for shrink, shift, color in ((0.88, 0.0, "#f59a13"), (0.74, -1.2, "#ffd93b"), (0.46, -2.4, "#fff6b8")):
		draw.polygon([tuple(((value - center) * shrink + center + shift) * WORK for value in point) for point in BOLT], fill=color)
	return icon.resize((SIDE, SIDE), Image.Resampling.BOX)


def outlined(icon: Image.Image) -> Image.Image:
	""" With a dark edge, to show on the bar as well as on the sky. """
	shape: Image.Image = icon.getchannel("A").point([255 * (value > 110) for value in range(256)])
	result: Image.Image = Image.new("RGBA", icon.size, "#14101c")
	result.putalpha(shape.filter(ImageFilter.MaxFilter(2 * OUTLINE - 1)))
	result.alpha_composite(icon)
	return result


if __name__ == "__main__":
	main()

