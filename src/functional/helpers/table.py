""" Text in columns, to the pixel, in the chat and in the menus, which center each line.

A text whose length is only known in game still fills its column: a copy of it in the font `<ns>:backwards`, where every character goes back by its own width,
returns to where it started.
"""
# Imports
from stewbeet import Font, Mem

# Constants
WIDTHS: dict[int, str] = {2: "!',.:;i|", 3: "`l", 4: ' "()*I[]t{}', 5: "<>fk", 7: "@~"}
""" Characters of the game's font by the pixels they take, the space after them included. """
DIGIT: int = 6
""" Pixels of any other character. """
EMOJI: int = 10
BLANKS: str = "!#&*+-./"
""" Characters of `<ns>:blanks`, each twice as wide as the one before it, from 1 pixel. StewBeet would give letters and digits a language key. """


# Functions
def text_width(text: str, *, bold: bool = False) -> int:
	""" Pixels a text takes.

	>>> text_width("Kills"), text_width("Kills", bold=True), text_width("⚔ ")
	(20, 25, 14)
	"""
	widths: dict[str, int] = {char: width for width, chars in WIDTHS.items() for char in chars}
	return sum(widths.get(char, DIGIT if char.isascii() else EMOJI) + bold for char in text)


def blank_text(pixels: int) -> str:
	""" Characters of the font `<ns>:blanks` taking that many pixels, 255 at most.

	>>> blank_text(6)
	'#&'
	"""
	return "".join(char for bit, char in enumerate(BLANKS) if pixels >> bit & 1)


def blank(pixels: int) -> str:
	""" SNBT of an empty space. """
	return f'{{text:"{blank_text(pixels)}",font:"{Mem.ctx.project_id}:blanks"}}'


def at_left(text: str, width: int) -> str:
	""" SNBT of a text starting a column that wide.

	Args:
		text: Components separated by commas, macro variables allowed: neither bold nor with a font, and only characters of a keyboard.
	"""
	return f"{text},{backwards(text)},{blank(width)}"


def at_right(text: str, width: int) -> str:
	""" The same as `at_left`, for a text ending its column. """
	return f"{blank(width)},{backwards(text)},{text}"


def backwards(text: str) -> str:
	""" SNBT showing nothing, which goes back by the width of a text. """
	return f'{{text:"",font:"{Mem.ctx.project_id}:backwards",extra:[{text}]}}'


def write_table_fonts() -> None:
	fonts: dict[str, dict[str, int]] = {
		"blanks": {char: 1 << bit for bit, char in enumerate(BLANKS)},
		"backwards": {char: -text_width(char) for char in map(chr, range(ord(" "), ord("~") + 1))},
	}
	for name, advances in fonts.items():
		Mem.ctx.assets.fonts[f"{Mem.ctx.project_id}:{name}"] = Font({"providers": [{"type": "space", "advances": advances}]})

