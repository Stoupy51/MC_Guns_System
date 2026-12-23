""" The places a match is fought over, as players see them: shapes laid on the ground, a letter in a ring above, and that letter on the locator bar.

All take the color of the zone's state, such as the one of the team holding it.
"""
# Imports
import math

from stewbeet import Font, JsonDict, Mem, Texture, WaypointStyle, write_versioned_function

from .zone_art import DASHES, DISC, LETTERS, RING, SHAPE_PIXELS, SQUARE, ZoneShape, draw_badge, draw_letter

# Constants
BLOCKS_AT_SCALE_1: float = SHAPE_PIXELS / 40
""" Width of a shape on a display of scale 1, which draws 40 pixels to the block. """
QUARTER_TURN_TICKS: int = 100
""" Time the dashes of a ring take to turn by a quarter. """
LABEL: str = '{"entity":"@s","nbt":"data.label","interpret":true}'
""" Component of the letter of the zone whose marker runs the command. """

NEUTRAL: str = "FFFFFF"
RED: str = "FF3B3B"
BLUE: str = "4A7DFF"
CONTESTED: str = "FFC23B"
BOMB_SITE: str = "FFAA00"
BOMB_DESTROYED: str = "555555"

HOLDERS: tuple[str, ...] = (NEUTRAL, RED, BLUE, CONTESTED)
""" By value of `#zone_holder`: nobody, a team, or both at once. """


# Functions
def write_zones() -> None:
	""" Write the fonts of the shapes and of the badges, the letters of the locator bar, and the functions painting and turning them. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# The ascent centers a shape on its display, whose origin is 2 pixels under the baseline.
	shapes: tuple[ZoneShape, ...] = (RING, DASHES, DISC, SQUARE)
	Mem.ctx.assets.fonts[f"{ns}:zones"] = Font({"providers": [
		{"type": "bitmap", "file": f"{ns}:font/zone_{shape.name}.png", "height": SHAPE_PIXELS, "ascent": SHAPE_PIXELS // 2 - 2, "chars": [shape.char]}
		for shape in shapes
	]})
	for shape in shapes:
		Mem.ctx.assets[ns].textures[f"font/zone_{shape.name}"] = Texture(shape.draw())
	badges: list[JsonDict] = []
	for letter, rows in LETTERS.items():
		dot: str = f"zone_{letter.lower()}"
		Mem.ctx.assets[ns].textures[f"font/{dot}"] = Texture(draw_badge(rows))
		badges.append({"type": "bitmap", "file": f"{ns}:font/{dot}.png", "height": 14, "ascent": 11, "chars": [letter]})
		Mem.ctx.assets[ns].textures[f"gui/sprites/hud/locator_bar_dot/{dot}"] = Texture(draw_letter(rows))
		Mem.ctx.assets[ns].waypoint_styles[dot] = WaypointStyle({"sprites": [f"{ns}:{dot}"]})
	Mem.ctx.assets.fonts[f"{ns}:zone_badges"] = Font({"providers": badges})

	write_versioned_function("multiplayer/gamemodes/zones/paint", f"""
$execute as @e[type=minecraft:text_display,tag={ns}.zone_paint,distance=..1] run data modify entity @s text.color set value "#$(color)"
$waypoint modify @n[type=minecraft:armor_stand,tag={ns}.zone_waypoint,distance=..1] color hex $(color)
""")

	## Run every tick as the marker of a held zone, at it, once #zone_holder is known.
	repaint: str = "\n".join(
		f"execute if score @s {ns}.mp.zone_holder matches {holder} run {paint_zone(color)}"
		for holder, color in enumerate(HOLDERS)
	)
	write_versioned_function("multiplayer/gamemodes/zones/show_holder", f"""
execute if score @s {ns}.mp.zone_holder = #zone_holder {ns}.data run return 0
scoreboard players operation @s {ns}.mp.zone_holder = #zone_holder {ns}.data
{repaint}

execute if data storage {ns}:multiplayer game{{gamemode:"dom"}} run function {ns}:v{version}/multiplayer/gamemodes/dom/sidebar
execute if data storage {ns}:multiplayer game{{gamemode:"hp"}} run function {ns}:v{version}/multiplayer/gamemodes/hp/sidebar
""")

	## Run as each player, when a match starts and when joining late.
	write_versioned_function("multiplayer/gamemodes/zones/receive_waypoints", f"""
# The locator bar shows the zones alone, from anywhere on the map. Players stop transmitting, or the dead would see them all: a spectator ignores the receive range.
attribute @s minecraft:waypoint_transmit_range base set 0
attribute @s minecraft:waypoint_receive_range base set 512
execute if data storage {ns}:multiplayer game{{gamemode:"ffa"}} run attribute @s minecraft:waypoint_receive_range base set 0
execute if data storage {ns}:multiplayer game{{gamemode:"tdm"}} run attribute @s minecraft:waypoint_receive_range base set 0
""")

	## Started with the match, and over with its last ring. The client smooths each quarter until the next call.
	dashes: str = f"@e[type=minecraft:text_display,tag={ns}.zone_{DASHES.name}]"
	write_versioned_function("multiplayer/gamemodes/zones/turn", f"""
execute unless entity {dashes} run return 0
scoreboard players add #zone_turn {ns}.data 1
scoreboard players operation #zone_turn {ns}.data %= #4 {ns}.data
execute store result storage {ns}:temp _zone_turn.angle float {math.pi / 2} run scoreboard players get #zone_turn {ns}.data
execute as {dashes} run function {ns}:v{version}/multiplayer/gamemodes/zones/turn_to with storage {ns}:temp _zone_turn
schedule function {ns}:v{version}/multiplayer/gamemodes/zones/turn {QUARTER_TURN_TICKS}t
""")
	write_versioned_function("multiplayer/gamemodes/zones/turn_to", f"""
$data merge entity @s {{start_interpolation:0,interpolation_duration:{QUARTER_TURN_TICKS},transformation:{{right_rotation:{{axis:[0f,0f,1f],angle:$(angle)}}}}}}
""")


def letter_lines(index: str, macro: str) -> str:
	""" Commands giving a zone its $(label), and its $(dot) on the locator bar.

	Args:
		index: Fake player holding its place in the map's list, from 0.
		macro: Path in `<ns>:temp` of the arguments of the macro summoning it.
	"""
	ns: str = Mem.ctx.project_id
	return "\n".join(
		f'execute if score {index} {ns}.data matches {place} run data modify storage {ns}:temp {macro} merge value {{label:"{letter}",dot:"{ns}:zone_{letter.lower()}"}}'
		for place, letter in enumerate(LETTERS)
	)


def summon_waypoint(tag: str, color: str = NEUTRAL) -> str:
	""" Macro line showing a zone at $(x) $(y) $(z) on the locator bar, as its $(dot).

	Args:
		tag: Suffix of its tag.
	"""
	ns: str = Mem.ctx.project_id
	return (
		f'$summon minecraft:armor_stand $(x) $(y) $(z) {{Tags:["{ns}.{tag}","{ns}.zone_waypoint","{ns}.multiplayer_entity"],Marker:true,Invisible:true,Invulnerable:true,NoGravity:true,'
		f'attributes:[{{id:"minecraft:waypoint_transmit_range",base:512.0}}],locator_bar_icon:{{style:"$(dot)",color:{int(color, 16)}}}}}'
	)


def summon_zone(tag: str, shapes: tuple[ZoneShape, ...], blocks: float, color: str = NEUTRAL) -> str:
	""" Macro lines summoning the displays of a zone at $(x) $(y) $(z), lettered $(label).

	Args:
		tag:    Suffix of the tag all carry.
		shapes: What is laid on the ground.
		blocks: Width of the zone.
	"""
	ns: str = Mem.ctx.project_id
	ground: str = "\n".join(summon_shape(f'"{ns}.{tag}","{ns}.zone_paint"', shape, blocks, color, layer) for layer, shape in enumerate(shapes))
	return f"""
{ground}
$summon minecraft:text_display $(x) $(y) $(z) {{Tags:["{ns}.{tag}","{ns}.zone_paint","{ns}.multiplayer_entity"],billboard:"center",text:{{"text":"$(label)","font":"{ns}:zone_badges","color":"#{color}"}},background:0,brightness:{{sky:15,block:15}},see_through:true,view_range:3.0f,transformation:{{translation:[0.0f,2.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[3.0f,3.0f,3.0f]}}}}
""".strip()


def summon_shape(tags: str, shape: ZoneShape, blocks: float, color: str, layer: int) -> str:
	""" Macro line laying a shape on the ground at $(x) $(y) $(z).

	Args:
		tags:  Quoted and separated by commas.
		color: As six hex digits.
		layer: Above the shapes of a lower one, from 0.
	"""
	ns: str = Mem.ctx.project_id
	scale: float = blocks / BLOCKS_AT_SCALE_1
	return (
		f'$summon minecraft:text_display $(x) $(y) $(z) {{Tags:[{tags},"{ns}.zone_{shape.name}","{ns}.multiplayer_entity"],text:{{"text":"{shape.char}","font":"{ns}:zones","color":"#{color}"}},'
		f"background:0,brightness:{{sky:15,block:15}},view_range:3.0f,transformation:{{translation:[0.0f,{0.03 + 0.015 * layer}f,0.0f],left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],"
		f"right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[{scale}f,{scale}f,1.0f]}}}}"
	)


def paint_zone(color: str) -> str:
	""" Command giving a color to the zone at the current position. """
	return f'function {Mem.ctx.project_id}:v{Mem.ctx.project_version}/multiplayer/gamemodes/zones/paint {{color:"{color}"}}'

