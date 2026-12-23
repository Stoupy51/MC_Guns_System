""" Where missions grants XP.

Missions has no level of its own, so everything pays into the Multiplayer pool.
Missions already runs on the multiplayer side (`mp.class`, `mp.team`, `mp.default`, the loadout and class functions),
and `progression/tick_player` shows the Multiplayer level outside Zombies, so a missions player watches that bar.

Three streams.
Kills ride an advancement, which any death credited to a player grants: a bullet, a knife or a grenade.
Headshots ride the shared `signals/on_kill` tag, guarded on a live missions game so the three listeners never pay for each other's kills.
Completing the mission is paid from the victory function, whose ranking shows what each player earned.

Mission kills use their own award rows instead of `kill` and `headshot`: the Multiplayer kills challenge counts the `kill` row, and its nodes say "Kill N players".
"""
# Imports
from stewbeet import Mem, write_advancement, write_versioned_function

from ..progression import Xp


# Functions
def generate_missions_xp() -> None:
	""" Write the kill and headshot listeners. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_advancement(f"{ns}:v{version}/missions/killed_enemy", {
		"criteria": {"requirement": {
			"trigger": "minecraft:player_killed_entity",
			"conditions": {"entity": {
				"type": "minecraft:entity_properties", "entity": "this",
				"predicate": {"entity_tags": {"all_of": [f"{ns}.mission_enemy"]}},
			}},
		}},
		"rewards": {"function": f"{ns}:v{version}/missions/xp/on_enemy_killed"},
	})
	write_versioned_function("missions/xp/on_enemy_killed", f"""
advancement revoke @s only {ns}:v{version}/missions/killed_enemy
execute unless data storage {ns}:missions game{{state:"active"}} run return fail
execute unless score @s {ns}.mi.in_game matches 1 run return fail

{Xp.give("mp", "mission_kill")}
""")

	## Run as the shooter. The state guard matters: multiplayer and zombies kills fire the same signal.
	## Headshots come from the payload, not #is_headshot, which the projectile path never resets (see zombies/xp).
	write_versioned_function("missions/xp/on_kill", f"""
execute unless data storage {ns}:missions game{{state:"active"}} run return fail
execute unless score @s {ns}.mi.in_game matches 1 run return fail

execute if data storage {ns}:signals on_kill{{headshot:1}} run {Xp.give("mp", "mission_headshot")}
""", tags=[f"{ns}:signals/on_kill"])

