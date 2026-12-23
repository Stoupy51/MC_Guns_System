""" The gauge of the action bar: how far a reload, a revive or any held action is, drawn as font glyphs of one width.

Its empty part stays dark whatever the color of the text, which only tints what is filled.
"""
# Imports
from PIL import Image
from stewbeet import Font, Language, Mem, Texture, write_versioned_function

# Constants
STEPS: int = 30
""" How many parts the gauge is cut into, two pixels each. """
WIDTH: int = 2 * STEPS + 3
HEIGHT: int = 6
""" Holds an empty row under the gauge, as a font refuses an ascent above the height of its glyphs. """
ASCENT: int = 6
""" Centers the gauge on the capitals of the text beside it. """
FIRST_CHAR: int = 0xE000
""" Start of the private use area. """


# Classes
class Gauge:
	""" The commands filling the gauge, and the text showing it. """

	# Functions
	@staticmethod
	def fill(value: str, maximum: str) -> str:
		""" Commands setting the gauge to `value` out of `maximum`, for `component` to show.

		Args:
			value:   Fake player of `<ns>.data`, whose score is clamped to the maximum.
			maximum: Fake player of `<ns>.data`; a constant is written `#100`.
		"""
		ns: str = Mem.ctx.project_id
		return f"""
scoreboard players operation #gauge {ns}.data = {value} {ns}.data
scoreboard players operation #gauge {ns}.data *= #{STEPS} {ns}.data
scoreboard players operation #gauge {ns}.data /= {maximum} {ns}.data
execute unless score #gauge {ns}.data matches 0.. run scoreboard players set #gauge {ns}.data 0
execute if score #gauge {ns}.data matches {STEPS}.. run scoreboard players set #gauge {ns}.data {STEPS}
execute store result storage {ns}:temp gauge.steps int 1 run scoreboard players get #gauge {ns}.data
function {ns}:v{Mem.ctx.project_version}/shared/set_gauge with storage {ns}:temp gauge
""".strip()

	@staticmethod
	def component(color: str) -> str:
		""" SNBT showing the gauge as filled last. """
		return f'{{"storage":"{Mem.ctx.project_id}:temp","nbt":"gauge.text","interpret":true,"color":"{color}"}}'


# Functions
def write_gauge() -> None:
	""" Write the font `<ns>:gauge`, the names of its characters, and the function choosing one. """
	ns: str = Mem.ctx.project_id
	language: Language = Mem.ctx.assets.languages.setdefault("minecraft:en_us", Language({}))
	sheet: Image.Image = Image.new("RGBA", (WIDTH, HEIGHT * (STEPS + 1)))
	for steps in range(STEPS + 1):
		top: int = HEIGHT * steps
		sheet.paste((0, 0, 0, 150), (0, top, WIDTH, top + HEIGHT - 1))
		sheet.paste((255, 255, 255, 60), (1, top + 1, WIDTH - 1, top + HEIGHT - 2))
		sheet.paste((255, 255, 255, 255), (1, top + 1, 1 + round((WIDTH - 2) * steps / STEPS), top + HEIGHT - 2))
		language.data[f"{ns}.gauge.{steps}"] = chr(FIRST_CHAR + steps)

	Mem.ctx.assets[ns].textures["font/gauge"] = Texture(sheet)
	Mem.ctx.assets.fonts[f"{ns}:gauge"] = Font({"providers": [{
		"type": "bitmap", "file": f"{ns}:font/gauge.png", "height": HEIGHT, "ascent": ASCENT,
		"chars": [chr(FIRST_CHAR + steps) for steps in range(STEPS + 1)],
	}]})

	write_versioned_function("shared/set_gauge", f"""
$data modify storage {ns}:temp gauge.text set value {{"translate":"{ns}.gauge.$(steps)","fallback":"","font":"{ns}:gauge","shadow_color":0}}
""")

