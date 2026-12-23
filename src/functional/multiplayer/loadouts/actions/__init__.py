""" Loadout actions: select, favorite, like, delete and visibility toggles.  """
# Imports
from .manage import write_loadout_management
from .reactions import write_loadout_reactions
from .selection import write_loadout_selection
from .target import write_loadout_target


# Functions
def generate_actions() -> None:
	write_loadout_target()
	write_loadout_selection()
	write_loadout_reactions()
	write_loadout_management()

