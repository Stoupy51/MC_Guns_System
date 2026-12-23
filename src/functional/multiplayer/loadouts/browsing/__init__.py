""" Loadout browsing: the marketplace, My Loadouts and the page of one loadout.  """
# Imports
from .card import write_loadout_card
from .lists import write_loadout_lists


# Functions
def generate_browsing() -> None:
	write_loadout_card()
	write_loadout_lists()

