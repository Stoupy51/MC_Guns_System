""" The gun an enemy drops, whatever kills it. """
# Imports
from stewbeet import Mem, write_versioned_function


# Functions
def write_enemy_drops() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## @e and @n never select a dying mob, but its UUID does: the UUID of each enemy is kept in {ns}:missions enemies.
	## Run as an enemy, at it. A text display resolves the selector, whose insertion is the UUID as text.
	write_versioned_function("missions/track_enemy", f"""
tag @s add {ns}.tracked
execute summon minecraft:text_display run function {ns}:v{version}/missions/store_uuid
tag @s remove {ns}.tracked
""")
	write_versioned_function("missions/store_uuid", f"""
data modify entity @s text set value {{selector:"@n[tag={ns}.tracked]"}}
data modify storage {ns}:missions enemies append value {{}}
data modify storage {ns}:missions enemies[-1].uuid set from entity @s text.insertion
kill @s
""")

	## A bullet or an explosion drops the gun of its victim itself. This catches the other deaths: knife, fall, fire, boundary.
	write_versioned_function("missions/find_dead_enemies", f"""
tag @e[tag={ns}.mission_enemy] add {ns}.alive
data modify storage {ns}:temp _enemy_iter set from storage {ns}:missions enemies
function {ns}:v{version}/missions/next_enemy
tag @e[tag={ns}.alive] remove {ns}.alive
""")
	write_versioned_function("missions/next_enemy", f"""
function {ns}:v{version}/missions/check_enemy with storage {ns}:temp _enemy_iter[0]
data remove storage {ns}:temp _enemy_iter[0]
execute if data storage {ns}:temp _enemy_iter[0] run function {ns}:v{version}/missions/next_enemy
""")
	write_versioned_function("missions/check_enemy", f"""
$execute as $(uuid) if entity @s[tag=!{ns}.alive,tag=!{ns}.drop_done] at @s run function {ns}:v{version}/missions/drop_enemy_weapon
""")

	## Run as the dying enemy, at it. Mobs hold their gun in equipment.mainhand; the rest of the drop is core/weapon_drop.
	write_versioned_function("missions/drop_enemy_weapon", f"""
tag @s add {ns}.drop_done

data remove storage {ns}:temp _dropw
data modify storage {ns}:temp _dropw set from entity @s equipment.mainhand

# Mob guns track no live ammo: 0 makes the drop carry half a magazine, like a player's empty gun.
scoreboard players set #drop_ammo {ns}.data 0
function {ns}:v{version}/shared/drops/drop
""")

