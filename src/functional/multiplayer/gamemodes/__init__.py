""" Gamemode-specific logic for multiplayer: FFA, TDM, Domination, Hardpoint, Search & Destroy, Demolition. """
# Imports
from stewbeet import Mem, write_load_file

from .bomb import generate_demolition, generate_search_and_destroy
from .bomb.visuals import BombVisuals
from .domination import generate_domination
from .free_for_all import generate_free_for_all
from .hardpoint import generate_hardpoint
from .team_deathmatch import generate_team_deathmatch
from .zones import write_zones


# Functions
def generate_gamemodes() -> None:
	ns: str = Mem.ctx.project_id

	## The demo_* objectives are per entity: each bomb site keeps its own state, since two can be planted or defused at once.
	write_load_file(f"""
# Who is seen holding a zone: 0 nobody, 1 red, 2 blue, 3 both at once.
scoreboard objectives add {ns}.mp.zone_holder dummy
scoreboard objectives add {ns}.mp.dom_progress dummy
scoreboard objectives add {ns}.mp.dom_owner dummy
scoreboard objectives add {ns}.demo_state dummy
scoreboard objectives add {ns}.demo_prog dummy
scoreboard objectives add {ns}.demo_fuse dummy
scoreboard objectives add {ns}.demo_owner dummy
""")

	write_zones()
	generate_free_for_all()
	generate_team_deathmatch()
	generate_domination()
	generate_hardpoint()
	BombVisuals.write_progress()
	generate_search_and_destroy()
	generate_demolition()

