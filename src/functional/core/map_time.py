""" The time of day of each map, kept as the `time` of its storage entry.

The clock of a dimension is shared by the lobby, the maps and every game running in it. The game reads the sky and its light from the biome too,
so a time of day is a biome, painted over the area of the map when a game loads it.
"""
# Imports
from dataclasses import dataclass

from beet.contrib.worldgen import WorldgenBiome
from stewbeet import JsonDict, Mem, write_versioned_function

# Constants
MARGIN: int = 16
""" Blocks painted around a map, so its sky does not fade near the edges. The game loads the chunks next to a forceloaded one. """
RADIUS: int = 48
""" Blocks taken around the base of a map without boundaries, the margin aside. """


# Classes
@dataclass(frozen=True)
class MapTime:
	""" A time of day: the `minecraft:day` timeline of the game, read at one tick and applied to the overworld's colours. """
	name: str
	""" Value of a map's `time`, and id of the biome. """
	label: str
	color: str
	sky: str
	fog: str
	clouds: str
	horizon: str
	light: str
	light_factor: float
	stars: float
	sun_angle: float
	""" Degrees from the zenith, westwards. """

	@property
	def attributes(self) -> JsonDict:
		return {
			"minecraft:visual/sky_color": self.sky,
			"minecraft:visual/fog_color": self.fog,
			"minecraft:visual/cloud_color": self.clouds,
			"minecraft:visual/sunrise_sunset_color": self.horizon,
			"minecraft:visual/sky_light_color": self.light,
			"minecraft:visual/sky_light_factor": self.light_factor,
			"minecraft:visual/star_brightness": self.stars,
			"minecraft:visual/sun_angle": self.sun_angle,
			"minecraft:visual/moon_angle": self.sun_angle + 180.0,
			"minecraft:visual/star_angle": self.sun_angle,
		}


NIGHT: MapTime = MapTime(
	name="night", label="Night", color="#a0b0ff", sky="#000000", fog="#0b0d16", clouds="#cc191926", horizon="#00b33333",
	light="#7a7aff", light_factor=0.24, stars=0.5, sun_angle=180.0,
)
MAP_TIMES: tuple[MapTime, ...] = (
	MapTime(
		name="sunrise", label="Sunrise", color="yellow", sky="#4e6ca5", fog="#8191ad", clouds="#ccaeaeb3", horizon="#e9e07233",
		light="#a8a8ff", light_factor=0.5, stars=0.16, sun_angle=274.6,
	),
	MapTime(
		name="day", label="Day", color="aqua", sky="#78a7ff", fog="#c0d8ff", clouds="#ccffffff", horizon="#00ffe533",
		light="#ffffff", light_factor=1.0, stars=0.0, sun_angle=0.0,
	),
	MapTime(
		name="sunset", label="Sunset", color="gold", sky="#4e6ca5", fog="#8191ad", clouds="#ccaeaeb3", horizon="#e9e07233",
		light="#a8a8ff", light_factor=0.5, stars=0.16, sun_angle=85.4,
	),
	NIGHT,
)


# Functions
def write_map_times() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## Plains, without its animals and monsters.
	Mem.ctx.require("beet.contrib.worldgen")
	for time in MAP_TIMES:
		Mem.ctx.data[f"{ns}:{time.name}"] = WorldgenBiome({
			"attributes": time.attributes,
			"carvers": [],
			"downfall": 0.4,
			"effects": {"water_color": "#3f76e4"},
			"features": [],
			"has_precipitation": True,
			"temperature": 0.8,
		})

	sides: str = "\n".join(
		f"""scoreboard players operation #time_{side} {ns}.data = #gm_base_{side[0]} {ns}.data
scoreboard players {outwards} #time_{side} {ns}.data {RADIUS}
$execute if data storage {ns}:$(mode) game.map.boundaries[1] run scoreboard players operation #time_{side} {ns}.data = #bound_{side} {ns}.data
execute store result storage {ns}:temp _time.{side} int 1 run scoreboard players {outwards} #time_{side} {ns}.data {MARGIN}
"""
		for side, outwards in (("x1", "remove"), ("z1", "remove"), ("x2", "add"), ("z2", "add"))
	)
	## Run in the dimension of a map whose chunks are loaded. Usage: {mode:"zombies"}
	write_versioned_function("shared/apply_time", f"""
$execute unless data storage {ns}:$(mode) game.map.time run return 0
$data modify storage {ns}:temp _time.biome set from storage {ns}:$(mode) game.map.time

{sides}
execute store result storage {ns}:temp _time.limit int 1 run gamerule max_block_modifications
function {ns}:v{version}/shared/paint_time with storage {ns}:temp _time
""")
	write_versioned_function("shared/paint_time", f"""
gamerule max_block_modifications 2147483647
$fillbiome $(x1) -64 $(z1) $(x2) 319 $(z2) {ns}:$(biome)
$gamerule max_block_modifications $(limit)
""")

