""" Loading a map by id into {ns}:temp map_load.result, and keeping games and the map editor off each other's place. """
# Imports
from stewbeet import Mem, write_versioned_function


# Functions
def write_shared_map_loading() -> None:
		ns: str = Mem.ctx.project_id
		shared: str = f"{ns}:v{Mem.ctx.project_version}/shared/maps"
		modes: tuple[str, ...] = ("multiplayer", "missions", "zombies")

		# Copies only the map asked for: a mode's whole list would be copied into temp storage and left there.
		for mode in modes:
			write_versioned_function(f"{mode}/load_map_from_storage", f"""
data remove storage {ns}:temp map_load
$execute store success score #map_load_found {ns}.data run data modify storage {ns}:temp map_load.result set from storage {ns}:maps {mode}[{{id:"$(map_id)"}}]
""")

		## Macro {map}: storage and path of a map. Leaves 1 in #being_edited when an editor is open at its place, for this map or for one of another mode there.
		## #same_place is also 1 for a session whose editors all disconnected.
		write_versioned_function("shared/maps/being_edited", f"""
scoreboard players set #being_edited {ns}.data 0
scoreboard players set #same_place {ns}.data 0
$execute if data storage {ns}:temp map_edit.map run function {shared}/same_place {{a:"{ns}:temp map_edit.map",b:"$(map)"}}
execute if entity @a[tag={ns}.map_editor] run scoreboard players operation #being_edited {ns}.data = #same_place {ns}.data
""")

		## Macro {map}: as above. Leaves 1 in #being_played when a game of any mode runs at its place.
		write_versioned_function("shared/maps/being_played", f"scoreboard players set #same_place {ns}.data 0\n" + "".join(f"""
$execute if data storage {ns}:{mode} game.map unless data storage {ns}:{mode} game{{state:"lobby"}} run function {shared}/same_place {{a:"{ns}:{mode} game.map",b:"$(map)"}}
execute if score #same_place {ns}.data matches 1 run return run scoreboard players set #being_played {ns}.data 1
""" for mode in modes) + f"\nscoreboard players set #being_played {ns}.data 0\n")

		## Macro {a, b}: storage and path of two maps. Leaves 1 in #same_place when they share their dimension and base.
		write_versioned_function("shared/maps/same_place", f"""
data modify storage {ns}:temp _place set value {{a:{{dimension:"minecraft:overworld"}},b:{{dimension:"minecraft:overworld"}}}}
$data modify storage {ns}:temp _place.a.dimension set from storage $(a).dimension
$data modify storage {ns}:temp _place.a.base set from storage $(a).base_coordinates
$data modify storage {ns}:temp _place.b.dimension set from storage $(b).dimension
$data modify storage {ns}:temp _place.b.base set from storage $(b).base_coordinates

# `data modify ... set` succeeds only when the value changes.
scoreboard players set #same_place {ns}.data 1
execute store success score #other_place {ns}.data run data modify storage {ns}:temp _place.a set from storage {ns}:temp _place.b
scoreboard players operation #same_place {ns}.data -= #other_place {ns}.data
""")

