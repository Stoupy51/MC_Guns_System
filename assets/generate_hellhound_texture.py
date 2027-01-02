""" Paints the hound of the Zombies mode, a wolf whose burnt hide cracks over embers, into textures/hellhound.png.

python assets/generate_hellhound_texture.py
"""
# Imports
from dataclasses import dataclass
from pathlib import Path

import numpy as np
from numpy.typing import NDArray
from PIL import Image, ImageColor

# Constants
DETAIL: int = 4
""" Pixels painted for each one of the vanilla texture, which is 64 by 32. """
PLATE: float = 1.9
""" Size of a plate of hide, in vanilla pixels. """
HIDE: list[str] = ["#0b080d", "#15111a", "#211b23", "#30272a", "#463733"]
EMBERS: list[str] = ["#3d0c0c", "#8f1f0b", "#dc460e", "#ff8a22", "#ffd066"]
""" From the rim of a crack to its middle. """
TOOTH: str = "#d8c39a"

EYE: tuple[str, ...] = (
	"RR......",
	"ROORR...",
	".ROYYOR.",
	"..ROYYOR",
	"...RROR.",
)
""" The one on the left of the texture, the other being its mirror. """
EYE_COLORS: dict[str, str] = {"R": EMBERS[1], "O": EMBERS[3], "Y": "#fff0b0"}

type Plane = NDArray[np.float64]


# Classes
@dataclass(frozen=True)
class Box:
	""" A cube of the wolf's model, with the vanilla corner of its texture and its size. """
	u: int
	v: int
	size: tuple[int, int, int]
	heat: float
	""" How wide and bright its cracks get, 1 reaching the last color of the embers. """
	lying: bool = False
	""" The trunk is drawn standing and turned by a quarter: its back is the face behind. """


BOXES: list[Box] = [
	Box(u=0, v=0, size=(6, 6, 4), heat=0.7),
	Box(u=16, v=14, size=(2, 2, 1), heat=0.5),
	Box(u=0, v=10, size=(3, 3, 4), heat=0.5),
	Box(u=18, v=14, size=(6, 9, 6), heat=1.1, lying=True),
	Box(u=21, v=0, size=(8, 6, 7), heat=1.0, lying=True),
	Box(u=0, v=18, size=(2, 8, 2), heat=1.0),
	Box(u=9, v=18, size=(2, 8, 2), heat=1.2),
]


# Functions
def main() -> None:
	pixels: NDArray[np.uint8] = np.zeros((32 * DETAIL, 64 * DETAIL, 4), dtype=np.uint8)
	for index, box in enumerate(BOXES):
		paint_box(pixels, box, np.random.default_rng(index))
	paint_eyes(pixels)
	paint_teeth(pixels)
	Image.fromarray(pixels).save(Path(__file__).parent / "textures/hellhound.png", optimize=True)


def paint_box(pixels: NDArray[np.uint8], box: Box, rng: np.random.Generator) -> None:
	""" Paint the six faces from one volume of plates, so that a crack goes on around the edges. """
	width, height, depth = box.size
	cells: list[Plane] = [np.arange(-1, side / PLATE + 1) for side in box.size]
	seeds: Plane = np.stack(np.meshgrid(*cells, indexing="ij"), axis=-1).reshape(-1, 3)
	seeds = (seeds + rng.uniform(0.1, 0.9, seeds.shape)) * PLATE
	tones: NDArray[np.int64] = rng.integers(1, 4, len(seeds))

	across, down, back = (np.arange(side * DETAIL) / DETAIL + 0.5 / DETAIL for side in box.size)
	faces: list[tuple[int, int, tuple[Plane | float, Plane | float, Plane | float]]] = [
		(depth, 0, (across[None, :], 0.0, back[::-1, None])),
		(depth + width, 0, (across[None, :], float(height), back[::-1, None])),
		(0, depth, (0.0, down[:, None], back[None, ::-1])),
		(depth, depth, (across[None, :], down[:, None], 0.0)),
		(depth + width, depth, (float(width), down[:, None], back[None, :])),
		(2 * depth + width, depth, (across[None, ::-1], down[:, None], float(depth))),
	]
	for left, top, place in faces:
		points: Plane = np.stack(np.broadcast_arrays(*place), axis=-1)
		colors: NDArray[np.uint8] = paint_hide(points, seeds, tones, box)
		y, x = (box.v + top) * DETAIL, (box.u + left) * DETAIL
		pixels[y:y + colors.shape[0], x:x + colors.shape[1]] = colors


def paint_hide(points: Plane, seeds: Plane, tones: NDArray[np.int64], box: Box) -> NDArray[np.uint8]:
	""" Color of each point: the plate of the nearest seed, or the ember between two. """
	distances: Plane = np.linalg.norm(points[:, :, None] - seeds, axis=-1)
	nearest: NDArray[np.int64] = distances.argmin(axis=-1)
	closest: Plane = np.sort(distances, axis=-1)
	gap: Plane = closest[..., 1] - closest[..., 0]

	# A plate is lit on its upper edge. Embers glow in patches, and more towards the paws.
	rise: Plane = points[..., 2] - seeds[nearest, 2] if box.lying else seeds[nearest, 1] - points[..., 1]
	lit: Plane = np.where(rise > 0.45, 1, np.where(rise < -0.45, -1, 0))
	hide: NDArray[np.int64] = np.clip(tones[nearest] + lit, 0, len(HIDE) - 1).astype(np.int64)
	patches: Plane = np.sin(points @ np.array([1.1, 0.6, 0.9]) + box.u) * np.sin(points @ np.array([-0.5, 0.9, 0.8]) + box.v)
	heat: Plane = box.heat * np.clip(0.35 + 0.9 * patches, 0, 1)
	if box.size[1] == 8:
		heat *= 0.5 + points[..., 1] / 8

	ember: NDArray[np.int64] = np.floor((heat - gap / 0.4) * len(EMBERS)).astype(np.int64)
	palette: NDArray[np.uint8] = np.array([ImageColor.getcolor(color, "RGBA") for color in (*HIDE, *EMBERS)], dtype=np.uint8)
	return palette[np.where(ember >= 0, len(HIDE) + np.clip(ember, 0, len(EMBERS) - 1), hide)]


def paint_eyes(pixels: NDArray[np.uint8]) -> None:
	""" Two slanted eyes on the front of the head, in sockets of black. """
	left, top, side = 4 * DETAIL, 4 * DETAIL, 6 * DETAIL
	pixels[top + 6:top + 13, left:left + 9] = ImageColor.getcolor(HIDE[0], "RGBA")
	for y, row in enumerate(EYE, start=top + 7):
		for x, mark in enumerate(row, start=left):
			if mark in EYE_COLORS:
				pixels[y, x] = ImageColor.getcolor(EYE_COLORS[mark], "RGBA")
	pixels[top + 6:top + 13, left + side - 9:left + side] = pixels[top + 6:top + 13, left:left + 9][:, ::-1]


def paint_teeth(pixels: NDArray[np.uint8]) -> None:
	""" A jaw open on embers, around the three sides of the snout. """
	top: int = 14 * DETAIL
	for x in range(11 * DETAIL):
		fang: bool = x % 4 == 1
		jaw: tuple[str, ...] = (HIDE[0], TOOTH if x % 4 != 3 else EMBERS[2], TOOTH if fang else EMBERS[3], EMBERS[2], HIDE[0])
		for y, color in enumerate(jaw, start=top + 6):
			pixels[y, x] = ImageColor.getcolor(color, "RGBA")

	nose: int = 4 * DETAIL + 4
	pixels[top:top + 3, nose:nose + 4] = ImageColor.getcolor(HIDE[0], "RGBA")
	pixels[top, nose + 1] = ImageColor.getcolor(HIDE[4], "RGBA")


if __name__ == "__main__":
	main()

