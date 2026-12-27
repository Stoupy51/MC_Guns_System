""" How a mystery box leaves and arrives: `o_zombie_magic_box_leave` and `o_zombie_magic_box_arrive` of Black Ops 2, tick by tick. """
# Imports
import math
from dataclasses import dataclass
from itertools import zip_longest

from .shared import LID_HINGE, QUARTER_TURNS, floats

# Constants
type Quaternion = tuple[float, float, float, float]
BOTTOM: tuple[float, float, float] = (0.0, -1.1, -0.05)
""" From the centre of a box to the middle of the bottom of its crate, about which it turns. """
BLOCKS: float = 1.5 / 100
""" Our box is drawn half as big again as that of the game, and so are its heights. """


# Classes
@dataclass(frozen=True)
class Flight:
	heights: tuple[int, ...]
	""" Centimetres above its spot in the game. """
	tumbles: tuple[int, ...]
	""" Degrees it has turned about its length, its front going up. """
	lids: tuple[int, ...]
	""" Degrees its lid is open. """
	sways: tuple[int, ...] = ()
	""" Degrees its right end is up, none past the last one. """

	def frames(self) -> str:
		""" SNBT list of each tick: the place of the hinge for each roll of the box, then the turns of the crate and of the lid. """
		return "[" + ",".join(
			frame(height * BLOCKS, tumble, lid, sway)
			for height, tumble, lid, sway in zip_longest(self.heights, self.tumbles, self.lids, self.sways, fillvalue=0)
		) + "]"


# Functions
def frame(height: float, tumble: int, lid: int, sway: int) -> str:
	crate: Quaternion = product(about_length(tumble), (0.0, 0.0, math.sin(math.radians(sway) / 2), math.cos(math.radians(sway) / 2)))
	x, y, z, w = crate
	arm: Quaternion = (LID_HINGE[0] - BOTTOM[0], LID_HINGE[1] - BOTTOM[1], LID_HINGE[2] - BOTTOM[2], 0.0)
	turned: Quaternion = product(product(crate, arm), (-x, -y, -z, w))
	right, up, front = BOTTOM[0] + turned[0], BOTTOM[1] + height + turned[1], BOTTOM[2] + turned[2]
	places: str = ",".join(floats((right * cos - up * sin, right * sin + up * cos, front)) for cos, sin in QUARTER_TURNS)
	return f"{{places:[{places}],crate:{floats(crate)},lid:{floats(product(crate, about_length(lid)))}}}"

def about_length(degrees: int) -> Quaternion:
	return (-math.sin(math.radians(degrees) / 2), 0.0, 0.0, math.cos(math.radians(degrees) / 2))

def product(first: Quaternion, second: Quaternion) -> Quaternion:
	ax, ay, az, aw = first
	bx, by, bz, bw = second
	return (
		aw * bx + ax * bw + ay * bz - az * by, aw * by - ax * bz + ay * bw + az * bx,
		aw * bz + ax * by - ay * bx + az * bw, aw * bw - ax * bx - ay * by - az * bz,
	)


LEAVE: Flight = Flight(
	heights=(
		0, 0, 1, 1, 2, 3, 4, 6, 8, 10, 12, 14, 17, 20, 23, 26, 29, 33, 36, 40, 44, 48, 51, 55, 58, 61, 64, 67, 70, 72, 75, 77, 80, 82, 84, 86,
		88, 90, 92, 94, 96, 98, 100, 102, 104, 106, 108, 110, 113, 115, 118, 120, 123, 125, 127, 128, 130, 132, 133, 134, 135, 137, 138, 139,
		140, 141, 142, 143, 144, 145, 146, 147, 149, 150, 152, 153, 155, 156, 157, 159, 160, 160, 160, 160, 160, 159, 158, 157, 156, 154, 152,
		151, 149, 148, 146, 144, 143, 142, 141, 140, 139, 139, 139, 139, 140, 142, 144, 147, 150, 154, 158, 163, 168, 172, 177, 182, 186, 191,
		195, 199, 202, 205, 207, 208, 209, 208, 207, 204, 198, 188, 175, 160, 145, 130, 115, 103, 94, 87, 82, 87, 101, 115, 135, 203, 310, 456,
		628, 824, 1033, 1251, 1468,
	),
	tumbles=(
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, -2, -2, -3, -3, -4, -4, -4, -5, -5, -5, -5, -5, -5, -5, -5, -5, -5, -5, -4, -4, -4, -5, -5, -5,
		-6, -6, -6, -7, -7, -8, -9, -9, -10, -10, -11, -11, -12, -12, -12, -12, -12, -12, -12, -12, -12, -11, -11, -11, -10, -10, -9, -8, -8,
		-7, -6, -6, -5, -4, -4, -3, -3, -2, -2, -1, -1, 0, 0, 0, 0, 3, 12, 26, 46, 70, 99, 133, 170, 212, 256, 304, 355, 409, 464, 522, 582,
		643, 705, 768, 831, 895, 959, 1022, 1086, 1155, 1228, 1306, 1387, 1471, 1557, 1646, 1736, 1828, 1920, 2012, 2104, 2196, 2286, 2374,
		2460, 2542, 2623, 2699, 2771, 2838, 2900, 2957, 3009, 3056, 3099, 3136, 3168, 3194, 3215, 3229, 3237, 3238, 3238, 3238, 3238, 3238,
		3238, 3238, 3238, 3238, 3238, 3238, 3238, 3238, 3238,
	),
	lids=(
		97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97, 97,
		97, 97, 97, 97, 97, 97, 97, 96, 95, 94, 92, 91, 89, 87, 86, 85, 84, 84, 84, 85, 86, 88, 90, 92, 94, 97, 99, 102, 105, 107, 110, 112, 115,
		117, 118, 119, 120, 121, 121, 120, 119, 117, 115, 111, 107, 102, 97, 87, 74, 59, 43, 29, 18, 9, 0, -8, -12, -9, 1, 36, 68, 62, 39, 14, 0,
		10, 30, 50, 56, 29, 1, 6, 19, 19, 3, 10, 40, 28, 5, 7, 32, 41, 30, 7, 1, 13, 26, 43, 60, 60, 41, 15, 0, 13, 23, 29, 38, 52, 65, 69, 60,
		35, 10, 0, 7, 9, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
	),
	sways=(
		0, 0, -1, -1, -2, -2, -3, -3, -4, -4, -4, -4, -4, -4, -4, -3, -3, -3, -3, -2, -2, -2, -1, -1, -1, -1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1,
		1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
	),
)
""" It floats and sways, tumbles nine times faster and faster, sinks, then shoots into the sky. """
LAUNCH_TICK: int = LEAVE.heights.index(82, 100)
""" When it is at its lowest, about to shoot up. """

ARRIVE: Flight = Flight(
	heights=(
		2334, 2329, 2316, 2293, 2264, 2227, 2183, 2133, 2078, 2017, 1952, 1882, 1809, 1733, 1655, 1574, 1492, 1410, 1327, 1244, 1161, 1081, 1001,
		925, 851, 780, 714, 652, 594, 543, 497, 459, 426, 403, 385, 370, 356, 344, 333, 324, 316, 310, 305, 301, 298, 296, 295, 295, 296, 298, 301,
		304, 308, 312, 317, 322, 328, 333, 339, 346, 352, 358, 364, 371, 376, 382, 388, 393, 397, 401, 405, 407, 409, 411, 411, 411, 409, 407, 404,
		399, 393, 386, 377, 367, 356, 342, 328, 311, 293, 258, 204, 137, 70, 16, 2, 5, 5, 2, 0,
	),
	tumbles=(
		-2, 5, 21, 49, 86, 133, 188, 251, 322, 400, 483, 573, 668, 767, 869, 976, 1084, 1195, 1307, 1420, 1533, 1645, 1757, 1866, 1974, 2079, 2180,
		2277, 2370, 2456, 2538, 2612, 2680, 2740, 2793, 2844, 2894, 2943, 2990, 3035, 3080, 3123, 3164, 3205, 3244, 3281, 3318, 3353, 3387, 3420,
		3452, 3482, 3512, 3540, 3567, 3593, 3619, 3642, 3665, 3687, 3708, 3728, 3747, 3765, 3782, 3798, 3814, 3828, 3842, 3855, 3867, 3878, 3888,
		3898, 3906, 3915, 3922, 3929, 3935, 3940, 3945, 3949, 3952, 3955, 3958, 3959, 3961, 3962, 3962, 3962, 3962, 3962, 3962, 3962, 3961, 3961,
		3960, 3960, 3960,
	),
	lids=(
		0, 0, 1, 2, 3, 4, 5, 7, 8, 10, 12, 13, 15, 16, 18, 19, 20, 20, 21, 21, 20, 20, 19, 17, 12, 7, 13, 33, 59, 88, 3, 31, 41, 28, 7, -1, -5, 17,
		65, 102, 98, 65, 35, 9, -2, 0, 5, 33, 89, 99, 50, 13, 3, -1, -2, -1, -1, 4, 13, 26, 45, 73, 97, 105, 98, 81, 62, 46, 31, 19, 11, 7, 5, 3, 1,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 7, 15, 23, 27, 29, 28, 23, 10, 0, 2, 3, 0,
	),
)
""" It falls from the sky tumbling, hovers until it has slowed down, then drops and hits the ground, its lid clapping. """
SLAM_TICK: int = ARRIVE.heights.index(2)
""" When it hits the ground. """

