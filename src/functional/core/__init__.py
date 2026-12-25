""" Core shared functions (shared mcfunctions used by multiplayer, missions, and zombies). """
# Imports
from .bounds import write_shared_bounds_functions
from .commands import write_shared_command_functions
from .death_messages import write_kill_icon
from .map_loading import write_shared_map_loading
from .map_menus import write_shared_map_menus
from .map_time import write_map_times
from .player_menus import write_player_menus
from .setup_menus import write_setup_map
from .spawning import CoreSpawning
from .teams import write_teams
from .teleport import write_shared_teleport_functions
from .weapon_drop import WeaponDrop
from .world_rules import write_world_rules


# Functions
def main() -> None:
	write_teams()
	write_shared_bounds_functions()
	write_shared_teleport_functions()
	write_shared_map_loading()
	write_map_times()
	write_shared_map_menus()
	write_player_menus()
	write_setup_map()
	write_shared_command_functions()
	CoreSpawning.write_shared_spawning_functions()
	CoreSpawning.write_spawn_teleport()
	WeaponDrop.write_shared_weapon_drop_functions()
	write_world_rules()
	write_kill_icon()

