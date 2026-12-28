""" Every hit this pack deals a player of a zombies game, so that the last one puts them down instead of killing them.

An enemy's blow is simulated: its weapon carries an enchantment that leaves next to nothing of the damage, yet the game still pushes the player, plays the sound and grants an advancement.
The advancement's function then reads the attack damage of the attacker and deals it.
A bullet, a blast or a trap asks `goes_down` before it deals its damage.
Falls, lava, drowning and whatever else the game deals alone still kill, and `zombies/on_respawn` brings the player back to their body.
"""
# Imports
from stewbeet import Mem, write_advancement, write_versioned_function

from ...helpers.enchantments import write_enchantment

# Constants
SIMULATED_SHARE: float = 0.00001
""" What is left of the damage of a simulated blow. """
SIMULATED_MAX: float = 0.05
""" Above any simulated blow, attack damage stopping at 2048, and below any real hit. """
TOUCH: float = 0.0001
""" Damage of a hit that only asks the game whether it would let one through. """


# Functions
def generate_hurt_player() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## Given to every enemy (see zombies/mob/simulate_hits). A share rather than a set amount: a weakened or nuked enemy deals 0, which the game refuses.
	## Only for direct blows: an arrow or a trident takes the enchantments of its weapon too, but not the damage of its shooter.
	write_enchantment("simulated_hit", {
		"minecraft:damage": [{
			"effect": {"type": "minecraft:multiply", "factor": SIMULATED_SHARE},
			"requirements": {"type": "minecraft:all_of", "terms": [
				{"type": "minecraft:entity_scores", "entity": "this", "scores": {f"{ns}.zb.in_game": 1}},
				{"type": "minecraft:damage_source_properties", "predicate": {"is_direct": True}},
			]},
		}],
		"minecraft:prevent_equipment_drop": {},
	})

	## The blow of an entity, not the touch of its bullet (see goes_down).
	write_advancement(f"{ns}:v{version}/zombies/simulated_hit", {
		"criteria": {"requirement": {
			"trigger": "minecraft:entity_hurt_player",
			"conditions": {"damage": {
				"dealt": {"max": SIMULATED_MAX},
				"blocked": False,
				"source_entity": {},
				"type": {"tags": [{"id": f"{ns}:bullet", "expected": False}]},
			}},
		}},
		"rewards": {"function": f"{ns}:v{version}/zombies/hurt_player/on_simulated_hit"},
	})
	write_versioned_function("zombies/hurt_player/on_simulated_hit", f"""
advancement revoke @s only {ns}:v{version}/zombies/simulated_hit
execute unless data storage {ns}:zombies game{{state:"active"}} run return fail

execute on attacker run tag @s add {ns}.zb_striker
data modify storage {ns}:temp _hit set value {{amount:0f,source:"minecraft:mob_attack by @n[tag={ns}.zb_striker]",scaled:true,landed:true}}
execute on attacker store result storage {ns}:temp _hit.amount float 0.001 run attribute @s minecraft:attack_damage get 1000
execute unless function {ns}:v{version}/zombies/hurt_player/goes_down run function {ns}:v{version}/zombies/hurt_player/deal with storage {ns}:temp _hit
tag @n[tag={ns}.zb_striker] remove {ns}.zb_striker
""")

	## Run as a player of the game, for damage of this pack that no difficulty scales. Usage: {amount:5,source:"minecraft:on_fire"}
	write_versioned_function("zombies/hurt_player/take", f"""
$data modify storage {ns}:temp _hit set value {{amount:$(amount),source:"$(source)"}}
execute unless function {ns}:v{version}/zombies/hurt_player/goes_down run function {ns}:v{version}/zombies/hurt_player/deal with storage {ns}:temp _hit
""")
	write_versioned_function("zombies/hurt_player/deal", "$return run damage @s $(amount) $(source)")

	# On every hit, the last one included. The grunt is budgeted per player (see vocals).
	reactions: str = f"""
execute unless score @s {ns}.zb.vox_attack > #total_tick {ns}.data run function {ns}:v{version}/zombies/vocals/attack
execute if score @s {ns}.special.widows_wine matches 1 run function {ns}:v{version}/zombies/perks/widows_on_hurt
""".strip()

	## Run as a player of the game about to take {ns}:temp _hit. Returns 1 once they are down in place of a hit that would have killed them, else fails for the caller to deal it.
	## _hit holds the arguments of /damage, then `scaled` if the difficulty changes the amount and `landed` if the game has already let it through.
	write_versioned_function("zombies/hurt_player/goes_down", f"""
# Resistance V, as during a Dying Wish: whatever hits them, they lose nothing.
execute if predicate {{type:"minecraft:entity_properties",entity:"this",predicate:{{effects:{{"minecraft:resistance":{{amplifier:{{min:4}}}}}}}}}} run return fail

# The damage before armor, as in the other modes.
execute store result score #zb_hit {ns}.data run data get storage {ns}:temp _hit.amount 1000
execute if data storage {ns}:temp _hit.scaled run function {ns}:v{version}/zombies/hurt_player/scale
execute store result score #zb_health {ns}.data run data get entity @s Health 1000
execute if score #zb_hit {ns}.data < #zb_health {ns}.data run return fail

# The game refuses a teammate's bullet, or a second hit within half a second. A touch it lets through plays the hurt sound.
data modify storage {ns}:temp _hit.amount set value {TOUCH:f}f
execute unless data storage {ns}:temp _hit.landed store success score #zb_hit {ns}.data run function {ns}:v{version}/zombies/hurt_player/deal with storage {ns}:temp _hit
execute if score #zb_hit {ns}.data matches 0 run return fail

{reactions}
execute at @s run function {ns}:v{version}/zombies/revive/on_down
return 1
""")

	## Leaves in #zb_hit what the game makes of it at this difficulty: min(d / 2 + 1, d) on Easy, 1.5 d on Hard.
	write_versioned_function("zombies/hurt_player/scale", f"""
execute store result score #difficulty {ns}.data run difficulty
execute if score #difficulty {ns}.data matches 1 if score #zb_hit {ns}.data matches 2001.. run scoreboard players add #zb_hit {ns}.data 2000
execute if score #difficulty {ns}.data matches 1 if score #zb_hit {ns}.data matches 4001.. run scoreboard players operation #zb_hit {ns}.data /= #2 {ns}.data
execute if score #difficulty {ns}.data matches 3 run scoreboard players operation #zb_hit {ns}.data *= #3 {ns}.data
execute if score #difficulty {ns}.data matches 3 run scoreboard players operation #zb_hit {ns}.data /= #2 {ns}.data
""")

	write_advancement(f"{ns}:v{version}/zombies/hurt_player", {
		"criteria": {"requirement": {
			"trigger": "minecraft:entity_hurt_player",
			"conditions": {"damage": {"dealt": {"min": SIMULATED_MAX}}},
		}},
		"rewards": {"function": f"{ns}:v{version}/zombies/hurt_player/on_hurt"},
	})
	write_versioned_function("zombies/hurt_player/on_hurt", f"""
# Revoked first, so it can trigger again.
advancement revoke @s only {ns}:v{version}/zombies/hurt_player
execute unless data storage {ns}:zombies game{{state:"active"}} run return fail
execute unless score @s {ns}.zb.in_game matches 1 run return fail

function {ns}:v{version}/zombies/hurt_player/launch_downward
{reactions}
""")

	write_versioned_function("zombies/hurt_player/launch_downward", r"""
# Counters the small upward knockback.
scoreboard players set $x player_motion.api.launch 0
scoreboard players set $y player_motion.api.launch -5000
scoreboard players set $z player_motion.api.launch 0
function player_motion:api/launch_xyz
""")

