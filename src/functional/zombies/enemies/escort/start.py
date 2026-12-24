""" Escort scoreboards, picking a zombie to escort and spawning the trader that leads it. """
# Imports
from stewbeet import (
	JsonDict,
	Mem,
	Predicate,
	set_json_encoder,
	write_load_file,
	write_versioned_function,
)

from .shared import ESCORT_HASTE, ESCORT_TTL, MAX_ESCORTS


# Functions
def write_escort_start() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## Matches the escort being processed (as traps/turret_id_match): traders on one path overlap, so the nearest may be another zombie's.
	id_ref: JsonDict = {"type": "minecraft:score", "target": {"type": "minecraft:fixed", "name": "#zb_escort_id"}, "score": f"{ns}.data"}
	Mem.ctx.data[ns].predicates[f"v{version}/zombies/escort/id_match"] = set_json_encoder(Predicate({
		"type": "minecraft:entity_scores",
		"entity": "this",
		"scores": {f"{ns}.zb.escort_id": {"min": id_ref, "max": id_ref}},
	}), max_level=-1)

	write_load_file(f"""
# Links a zombie to its trader.
scoreboard objectives add {ns}.zb.escort_id dummy

# Ticks left before the teleport-rescue fallback.
scoreboard objectives add {ns}.zb.escort_ttl dummy

# On the trader: its follow_range tier and the last wander_target written (see set_wander_target).
scoreboard objectives add {ns}.zb.escort_range dummy
scoreboard objectives add {ns}.zb.escort_tx dummy
scoreboard objectives add {ns}.zb.escort_ty dummy
scoreboard objectives add {ns}.zb.escort_tz dummy

# Gates the per-tick escorted-zombie scan.
scoreboard players add #zb_escort_count {ns}.data 0

# One-shot target of the next escort/start, reset there: 0 nearest player (stuck rescue, PaP lure),
# 1 a thrown monkey bomb, 2 the walk-to spot pinned on the zombie (data.walk_to).
scoreboard players add #zb_escort_mode {ns}.data 0

# Zombies and escort traders are allied, so the trader's AvoidEntityGoal(Zombie) never fires (it would flee at sprint speed)
# and zombies never attack it. Created at load, so a mid-game /reload cannot lose it.
team add {ns}.horde

# A zombie overlaps its trader and would push it off its path. Despite its name, pushOtherTeams has teammates push each other.
team modify {ns}.horde collisionRule never
""")

	# Stuck zombies try an escort before the teleport rescue, except on special rounds, whose packs outrun the trader.
	write_versioned_function("zombies/on_stuck_zombie", f"""
execute unless score #zb_special_round {ns}.data matches 1 unless entity @s[tag={ns}.zb_escort_failed] if score #zb_escort_count {ns}.data matches ..{MAX_ESCORTS - 1} run return run function {ns}:v{version}/zombies/escort/start
""", prepend=True)

	# Run as the stuck zombie, at it.
	write_versioned_function("zombies/escort/start", f"""
# A rider goes where its mount goes; the escort would pull it off.
execute on vehicle run return fail

# The trader walks and drags the frozen zombie. The team join covers zombies summoned before a mid-game /reload added the team.
tag @s add {ns}.zb_escorted
team join {ns}.horde @s
data modify entity @s NoAI set value 1b
scoreboard players add #zb_escort_serial {ns}.data 1
scoreboard players operation @s {ns}.zb.escort_id = #zb_escort_serial {ns}.data
scoreboard players operation @s {ns}.zb.escort_ttl = #zb_escort_serial {ns}.data
scoreboard players operation @s {ns}.zb.escort_ttl %= #20 {ns}.data
scoreboard players add @s {ns}.zb.escort_ttl {ESCORT_TTL}

# While escorted, stuck_x, stuck_z and stuck_ticks hold a block snapshot and a still counter; detach re-initializes them.
execute store result score @s {ns}.zb.stuck_x run data get entity @s Pos[0]
execute store result score @s {ns}.zb.stuck_z run data get entity @s Pos[2]
scoreboard players set @s {ns}.zb.stuck_ticks 0

# Invisible pathfinding taxi (see the escort module docstring for each NBT choice).
summon minecraft:wandering_trader ~ ~ ~ {{Tags:["{ns}.zb_escort","{ns}.zombies_entity","{ns}.zb_escort_new","global.ignore","global.ignore.kill"],Silent:1b,Invulnerable:1b,PersistenceRequired:1b,DespawnDelay:0,CanPickUpLoot:0b,DeathLootTable:"minecraft:empty",Offers:{{Recipes:[]}},active_effects:[{{id:"minecraft:invisibility",duration:-1,show_particles:0b}}]}}

team join {ns}.horde @n[tag={ns}.zb_escort_new]
scoreboard players operation @n[tag={ns}.zb_escort_new] {ns}.zb.escort_id = #zb_escort_serial {ns}.data

# Trader base speed = zombie speed / 0.35 (WanderToPositionGoal modifier). The base, not the effective value:
# a barricade freeze (-1024) would clamp the taxi to 0, and a just-detached zombie's Speed I would read 20% high.
execute store result storage {ns}:temp _escort.speed double 0.0028571 run attribute @s minecraft:movement_speed base get 1000
execute as @n[tag={ns}.zb_escort_new] run function {ns}:v{version}/zombies/escort/set_trader_speed with storage {ns}:temp _escort

# Monkey-bomb escorts target the thrown monkey: the flag routes retarget to retarget_monkey.
execute if score #zb_escort_mode {ns}.data matches 1 run tag @n[tag={ns}.zb_escort_new] add {ns}.zb_escort_monkey

# Walk-to spawns: the destination never moves, so the trader carries its own copy.
execute if score #zb_escort_mode {ns}.data matches 2 run tag @n[tag={ns}.zb_escort_new] add {ns}.zb_escort_walk
execute if score #zb_escort_mode {ns}.data matches 2 run data modify entity @n[tag={ns}.zb_escort_new] data.walk_to set from entity @s data.walk_to
scoreboard players set #zb_escort_mode {ns}.data 0

execute as @n[tag={ns}.zb_escort_new] at @s run function {ns}:v{version}/zombies/escort/retarget

tag @n[tag={ns}.zb_escort_new] remove {ns}.zb_escort_new
scoreboard players add #zb_escort_count {ns}.data 1
""")

	write_versioned_function("zombies/escort/set_trader_speed", f"""
$attribute @s minecraft:movement_speed base set $(speed)
attribute @s minecraft:movement_speed modifier add {ns}:escort_haste {ESCORT_HASTE / 0.35:.4f} add_value
""")

	# Run as a just-risen zombie: escort it to the spot its spawn names. Over the escort cap it spawns normally,
	# with the stuck rescue as the safety net.
	write_versioned_function("zombies/escort/start_to_target", f"""
execute if score #zb_escort_count {ns}.data matches {MAX_ESCORTS}.. run return 0
scoreboard players set #zb_escort_mode {ns}.data 2
function {ns}:v{version}/zombies/escort/start
""")

