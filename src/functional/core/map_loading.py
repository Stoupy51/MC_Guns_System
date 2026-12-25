""" Loading a map by id into {ns}:temp map_load.result. """
# Imports
from stewbeet import Mem, write_versioned_function


# Functions
def write_shared_map_loading() -> None:
		ns: str = Mem.ctx.project_id

		# Copies only the map asked for: a mode's whole list would be copied into temp storage and left there.
		for mode in ["multiplayer", "missions", "zombies"]:
			write_versioned_function(f"{mode}/load_map_from_storage", f"""
data remove storage {ns}:temp map_load
$execute store success score #map_load_found {ns}.data run data modify storage {ns}:temp map_load.result set from storage {ns}:maps {mode}[{{id:"$(map_id)"}}]
""")

		## Macro {map}: storage and path of a map. Leaves 1 in #being_edited when an editor is open at its place, for this map or for one of another mode there.
		write_versioned_function("shared/maps/being_edited", f"""
scoreboard players set #being_edited {ns}.data 0
execute unless entity @a[tag={ns}.map_editor] run return 0
data modify storage {ns}:temp _place set value {{edited:{{dimension:"minecraft:overworld"}},map:{{dimension:"minecraft:overworld"}}}}
data modify storage {ns}:temp _place.edited.dimension set from storage {ns}:temp map_edit.map.dimension
data modify storage {ns}:temp _place.edited.base set from storage {ns}:temp map_edit.map.base_coordinates
$data modify storage {ns}:temp _place.map.dimension set from storage $(map).dimension
$data modify storage {ns}:temp _place.map.base set from storage $(map).base_coordinates

# `data modify ... set` succeeds only when the value changes.
scoreboard players set #being_edited {ns}.data 1
execute store success score #other_place {ns}.data run data modify storage {ns}:temp _place.edited set from storage {ns}:temp _place.map
scoreboard players operation #being_edited {ns}.data -= #other_place {ns}.data
""")

