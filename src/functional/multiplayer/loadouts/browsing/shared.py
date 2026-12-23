""" What the loadout lists and a loadout's own page both read from a saved loadout. """
# Imports
from stewbeet import Mem

# Constants
DISPLAY_DEFAULTS: str = (
	'{name:"",owner_name:"?",public:0b,likes:0,favorites_count:0,points_used:0,main_gun:"",main_gun_display:"",primary_mag_count:1,'
	'secondary_gun:"",secondary_gun_display:"None",secondary_mag_count:0,equip_slot1:"",equip_slot1_name:"None",equip_slot2:"",equip_slot2_name:"None",perks:[]}'
)
""" Merged under a loadout before it is shown: one saved before a field existed lacks it, and a missing macro argument fails the whole line. """


# Functions
def loadout_trigger(base: int) -> str:
	""" Macro of the trigger value acting on a loadout, whose four-digit id is in `$(id4)`.

	>>> loadout_trigger(80000)
	'8$(id4)'
	"""
	return f"{base // 10000}$(id4)"


def id4_lines(entry: str) -> str:
	""" Lines giving an entry of `<ns>:temp` its `id4`, its id over four digits. """
	ns: str = Mem.ctx.project_id
	return f"""
execute store result score #id4 {ns}.data run data get storage {ns}:temp {entry}.id
execute store result storage {ns}:temp _id4 int 1 run scoreboard players add #id4 {ns}.data 10000
data modify storage {ns}:temp {entry}.id4 set string storage {ns}:temp _id4 1
""".strip()

