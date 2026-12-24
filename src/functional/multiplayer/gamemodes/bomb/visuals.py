""" The look of a planted bomb, and naming the site it went down on.

Both bomb modes put the same object on the same kind of site, so the entity trio and the chat announce live here rather than being typed twice with a drifting Y offset.
"""
# Imports
from stewbeet import write_versioned_function

from ....helpers import MGS_TAG
from ....helpers.gauges import Gauge
from ....progression import EARNER_TAG, Xp
from ..zones import LABEL

# Constants
TNT_LIFT: float = 0.625
""" How far up the half-scale TNT sits inside the site's chest.
A chest is 0.875 tall and the model is 0.5, so 0.625 leaves exactly half of it above the lid: buried at
0.0 it was invisible, and floating clear of the block looked like it was not attached to anything. """


# Classes
class BombVisuals:
	""" Entity trios and chat announces for a planted bomb. """

	# Functions
	@staticmethod
	def write_progress() -> None:
		""" Write what a player planting or defusing reads, run as them once the gauge is filled. """
		for action, doing, color in (("plant", "Planting", "gold"), ("defuse", "Defusing", "aqua")):
			write_versioned_function(f"multiplayer/gamemodes/bomb/show_{action}", f"""
data modify storage smithed.actionbar:input message set value {{json:["💣  ",{{"text":"{doing}  ","color":"{color}"}},{Gauge.component(color)}],priority:"conditional",freeze:3}}
function #smithed.actionbar:message
""")

	@staticmethod
	def planted_entities(ns: str, marker_tag: str, vis_tag: str, hud_tag: str, label: str) -> str:
		""" Return the three summons making up a planted bomb, at the current position.

		Args:
			marker_tag: Tag of the logical marker every gameplay check selects.
			vis_tag: Tag of the TNT block_display.
			hud_tag: Tag of the countdown text_display.
			label: Text the countdown starts on, before the first per-second rewrite.
		Returns:
			str: Three summon commands, one per line.
		"""
		return f"""summon minecraft:marker ~ ~ ~ {{Tags:["{ns}.{marker_tag}","{ns}.multiplayer_entity"]}}
summon minecraft:block_display ~ ~ ~ {{Tags:["{ns}.{vis_tag}","{ns}.multiplayer_entity"],block_state:"minecraft:tnt",transformation:{{translation:[-0.25f,{TNT_LIFT}f,-0.25f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.5f,0.5f,0.5f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}}}
summon minecraft:text_display ~ ~ ~ {{Tags:["{ns}.{hud_tag}","{ns}.multiplayer_entity"],billboard:"vertical",background:0,text:[{{"text":"💣 ","color":"white"}},{{"text":"{label}","color":"red","bold":true}}],transformation:{{translation:[0.0f,1.4f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.5f,1.5f,1.5f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}},shadow:true,see_through:true}}"""

	@staticmethod
	def announce_site(ns: str, before: str, after: str, xp_key: str, color: str = "red") -> str:
		""" Return the lines naming the site that runs them; the players tagged `EARNER_TAG` also read their XP.

		Args:
			before: Text in front of the site's letter.
			after:  Text behind it.
			xp_key: Row key in MP_AWARDS.
		"""
		line: str = f'{MGS_TAG},{{"text":"💣 ","color":"white"}},{{"text":"{before} ","color":"{color}","bold":true,"extra":[{LABEL},{{"text":"{after}"}}]}}'
		return f"""tellraw @a[scores={{{ns}.mp.in_game=1..}},tag=!{ns}.{EARNER_TAG}] [{line}]
tellraw @a[tag={ns}.{EARNER_TAG}] [{line},{Xp.suffix("mp", xp_key)}]"""

