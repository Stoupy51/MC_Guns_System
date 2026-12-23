""" What a weapon at its max Pack-a-Punch level gets: a flag on the item, and a scope and camo re-roll at a lower price. """
# Constants
REPAP_SCOPE_PRICE: int = 1000
""" Cost of re-rolling scope and camo on a weapon already at max Pack-a-Punch level. """

PAP_MAXED: str = "pap_maxed"
""" Stat set on a weapon at its max level, for the hover to know it without counting levels. """


# Functions
def mark_maxed(ns: str) -> str:
	""" The line flagging `_pap_extract`, once its new level is #pap_next. """
	return f"execute if score #pap_next {ns}.data = #pap_max {ns}.data run data modify storage {ns}:temp _pap_extract.stats.{PAP_MAXED} set value true"

