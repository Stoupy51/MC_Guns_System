""" Core datapack setup: player tick, regen, damage types, fonts and shared utilities.  """
# Imports
from ..helpers.gauges import write_gauge
from ..helpers.probes import Probe
from ..helpers.table import write_table_fonts
from .assets import write_assets
from .config_menu import write_config_menu
from .damage import write_damage_and_signals
from .objectives import write_objectives


# Functions
def main() -> None:
	Probe.write_functions()
	write_objectives()
	write_damage_and_signals()
	write_assets()
	write_gauge()
	write_table_fonts()
	write_config_menu()

