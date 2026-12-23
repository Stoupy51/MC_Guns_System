""" Shared command builders for zombies modules. """
# Imports
from stewbeet import Mem, write_versioned_function

from ..core.feedback import ZombiesFeedback
from ..helpers import MGS_TAG
from ..helpers.lifecycle import GameLifecycle

# Constants
NEEDS_POWER: str = '{"text":"Needs power","color":"red"}'
""" Why a machine waiting for the power switch is closed. """


# Classes
class ZombiesCommon:
	""" Common helpers. """

	# Functions
	@staticmethod
	def game_active_guard_cmd(ns: str) -> str:
		""" Return the standard guard command for active zombies games. """
		return GameLifecycle.game_active_guard(ns, "zombies")

	@staticmethod
	def write_deny_functions() -> None:
		""" The two handlers every "you can't do that" path in zombies falls back to. """
		# The message is a whole text component so auto.lang_file translates its English; the argument is `msg`, not `text`,
		# or the outer quoted value would be translated instead.
		write_versioned_function("zombies/deny/message", f"""
$tellraw @s [{MGS_TAG},$(msg)]
{ZombiesFeedback.zb_sound('deny')}
""")

		# Only the score holding the price differs.
		write_versioned_function("zombies/deny/not_enough_points", f"""
$tellraw @s [{MGS_TAG},{{"text":"You don't have enough points (","color":"red"}},{{"score":{{"name":"$(score)","objective":"$(obj)"}},"color":"yellow"}},{{"text":" needed).","color":"red"}}]
{ZombiesFeedback.zb_sound('deny')}
""")

	@staticmethod
	def deny_cmd(ns: str, version: str, component: str) -> str:
		""" One command showing `component` in chat with the deny sound, so it survives `return run`. """
		return f"function {ns}:v{version}/zombies/deny/message {{msg:'{component}'}}"

	@staticmethod
	def deny_not_enough_points_cmd(ns: str, version: str, price_score: str, objective: str = "") -> str:
		""" One command for the shared not-enough-points message, naming the score that holds the price. """
		obj: str = objective or f"{ns}.data"
		return f'function {ns}:v{version}/zombies/deny/not_enough_points {{score:"{price_score}",obj:"{obj}"}}'

	@staticmethod
	def price_prompt(name: str, price: str, *notes: str, objective: str = "data") -> str:
		""" Commands showing what the player looks at on their action bar, with its price in green when they can pay it, else in red.

		Args:
			name:      Components of its icon and name.
			price:     Fake player holding the price.
			notes:     Components after the price.
			objective: Suffix of the objective of `price`.
		"""
		ns: str = Mem.ctx.project_id
		parts: str = ",".join((
			f'["",{name}]', '"   "', f'{{"score":{{"name":"{price}","objective":"{ns}.{objective}"}},"color":"green","bold":true}}', '{"text":" points","color":"gray"}', *notes,
		))
		return f"""
data modify storage smithed.actionbar:input message set value {{json:[{parts}],priority:"conditional",freeze:5}}
execute if score @s {ns}.zb.points < {price} {ns}.{objective} run data modify storage smithed.actionbar:input message.json[2].color set value "red"
function #smithed.actionbar:message
""".strip()

	@staticmethod
	def closed_prompt(name: str, *reason: str) -> str:
		""" Commands showing on their action bar why what the player looks at cannot be bought now, in place of its price.

		Args:
			name:   Components of its icon and name.
			reason: Components saying why.
		"""
		return f"""
data modify storage smithed.actionbar:input message set value {{json:["",{name},"   ",{",".join(reason)}],priority:"conditional",freeze:5}}
function #smithed.actionbar:message
""".strip()

	@staticmethod
	def chip_in_notes(paid: str, total: str) -> tuple[str, ...]:
		""" Components telling how much of something paid in several times is already paid, from two fake players of `<ns>.data`. """
		ns: str = Mem.ctx.project_id
		return (
			'{"text":"   Paid ","color":"gray"}', f'{{"score":{{"name":"{paid}","objective":"{ns}.data"}},"color":"yellow"}}',
			'{"text":" / ","color":"gray"}', f'{{"score":{{"name":"{total}","objective":"{ns}.data"}},"color":"yellow"}}',
		)

	@staticmethod
	def gun_cd(ns: str) -> str:
		""" Return the custom-data predicate body matching any gun item.

		Returns:
			str: The body of a `custom_data~` item predicate, braces included.

		>>> ZombiesCommon.gun_cd("mgs")
		'{mgs:{gun:true}}'
		"""
		return "{" + ns + ":{gun:true}}"

