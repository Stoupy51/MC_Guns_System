""" Places shown on the locator bar: their icon, and the entity that sends it. """
# Imports
from stewbeet import Mem, Texture, WaypointStyle


# Functions
def write_locator_icon(name: str, icon: Texture) -> None:
	""" Register `<ns>:<name>` as a style of waypoint.

	Args:
		icon: Drawn on 9 by 9 pixels of the interface whatever its size, and tinted by the color of the waypoint.
	"""
	ns: str = Mem.ctx.project_id
	Mem.ctx.assets[ns].textures[f"gui/sprites/hud/locator_bar_dot/{name}"] = icon
	Mem.ctx.assets[ns].waypoint_styles[name] = WaypointStyle({"sprites": [f"{ns}:{name}"]})


def summon_on_locator_bar(place: str, tags: str, style: str, color: str) -> str:
	""" Command showing a place on the locator bar, from 512 blocks around.

	Args:
		tags:  Quoted and separated by commas.
		color: As six hex digits.
	"""
	return (
		f"summon minecraft:armor_stand {place} {{Tags:[{tags}],Marker:true,Invisible:true,Invulnerable:true,NoGravity:true,"
		f'attributes:[{{id:"minecraft:waypoint_transmit_range",base:512.0}}],locator_bar_icon:{{style:"{style}",color:{int(color, 16)}}}}}'
	)

