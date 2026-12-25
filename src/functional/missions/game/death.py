""" Player death, spectating and respawning. """
# Imports
from stewbeet import Mem, write_versioned_function

from ...core.death_messages import KillCopy, kill_icon_lines, write_death_messages
from ...helpers.text import Text
from ...helpers.titles import TitleTimes


# Functions
def write_missions_death() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# Run as the victim when a bullet or explosion would be lethal (utils/signal_and_damage); `{ns}:input with` may hold amount and attacker.
	# The player is healed instead of dying, so vanilla never moves them to the world spawn and the respawn teleport below has a valid position.
	write_versioned_function("missions/simulate_death", f"""
# A second bullet in the same tick, or an OOB kill on top of one.
execute if score @s {ns}.mp.spectate_timer matches 1.. run return 0
execute if entity @s[gamemode=spectator] run return 0

# Healed so the player never really dies.
effect give @s instant_health 1 10 true
scoreboard players add @s {ns}.mi.deaths 1
scoreboard players add @s {ns}.st.mi.deaths 1

# `{ns}:input with` is shared scratch that the damage signal reuses.
data modify storage {ns}:temp _mi_death set from storage {ns}:input with
scoreboard players set #mp_kill_headshot {ns}.data 0
execute store result score #mp_kill_headshot {ns}.data run data get storage {ns}:temp _mi_death.headshot

# Hit effects, hitmarker and DPS, for hits.
execute if data storage {ns}:temp _mi_death.amount run function #{ns}:signals/damage with storage {ns}:temp _mi_death

{kill_icon_lines("_mi_death")}
execute if data storage {ns}:temp _mi_death.attacker run function {ns}:v{version}/missions/tag_attacker with storage {ns}:temp _mi_death

# No vanilla death: the body is still where it fell, so the camera stays there instead of snapping to a teammate.
scoreboard players set @s {ns}.mi.died_here 1

function {ns}:v{version}/missions/enter_death_spectate
""")

	## Vanilla-death fallback (fall, lava, drowning, the OOB kill) for what the simulated path cannot intercept.
	## Vanilla already moved the player, so they respawn at a mission spawn.
	write_versioned_function("missions/on_respawn", f"""
scoreboard players set @s {ns}.mp.death_count 0

# Already handled as a simulated death in the same tick.
execute if score @s {ns}.mp.spectate_timer matches 1.. run return run scoreboard players reset @s {ns}.mp.killed_by
execute if entity @s[gamemode=spectator] run return run scoreboard players reset @s {ns}.mp.killed_by

# An enemy's melee is a vanilla death, credited from multiplayer/note_killer.
scoreboard players operation #temp {ns}.mp.killed_by = @s {ns}.mp.killed_by
tag @e[predicate={ns}:v{version}/multiplayer/is_noted_killer] add {ns}.temp_killer
scoreboard players reset @s {ns}.mp.killed_by
scoreboard players set #mp_kill_headshot {ns}.data 0
data modify storage {ns}:temp kill_icon set value ""

scoreboard players add @s {ns}.mi.deaths 1
scoreboard players add @s {ns}.st.mi.deaths 1
scoreboard players set @s {ns}.mi.died_here 0

function {ns}:v{version}/missions/enter_death_spectate
""")

	## Run as the victim; $(attacker) is the attacker selector.
	write_versioned_function("missions/tag_attacker", f"$tag $(attacker) add {ns}.temp_killer")

	## The killer is an enemy, or a teammate whose lethal shot skipped friendly fire.
	players: str = f"@a[scores={{{ns}.mi.in_game=1..}}]"
	write_death_messages("missions", players, [
		KillCopy(audience=players, killer=Text.player(ns, f"@a[tag={ns}.temp_killer]"), condition=f" if entity @a[tag={ns}.temp_killer]"),
		KillCopy(audience=players, killer=f'{{"selector":"@e[tag={ns}.temp_killer,limit=1]"}}', condition=f" unless entity @a[tag={ns}.temp_killer]"),
	])

	## Run as the dying player, for both paths above, with {ns}.temp_killer on whoever killed them.
	write_versioned_function("missions/enter_death_spectate", f"""
tag @s add {ns}.temp_victim
execute if entity @s[tag={ns}.temp_killer] run function {ns}:v{version}/missions/random_self_kill_message
execute unless entity @s[tag={ns}.temp_killer] if entity @e[tag={ns}.temp_killer] run function {ns}:v{version}/missions/random_kill_message
execute unless entity @e[tag={ns}.temp_killer] run function {ns}:v{version}/missions/random_death_message
tag @e[tag={ns}.temp_killer] remove {ns}.temp_killer
tag @s remove {ns}.temp_victim

# A stuck grenade stays where the player died instead of following them to their respawn.
scoreboard players reset @s {ns}.stuck_id

# First, while the gun is still held: it can be picked up for 30 s.
execute at @s run function {ns}:v{version}/multiplayer/drop_held_weapon

# 3 s of spectating before the respawn.
gamemode spectator @s
# A simulated death keeps the effects of a flashbang.
effect clear @s darkness
effect clear @s blindness
scoreboard players set @s {ns}.mp.spectate_timer 60

# A simulated death keeps the camera at the death point; a vanilla death already moved the player, so they spectate a teammate.
execute unless score @s {ns}.mi.died_here matches 1 run function {ns}:v{version}/missions/spectate_random_player

{TitleTimes.RESPAWN.cmd()}
title @s title ["☠"]
title @s subtitle [{{"text":"Respawning in 3 seconds...","color":"gray"}}]
execute at @s run playsound minecraft:entity.player.hurt ambient @s
""")

	write_versioned_function("missions/spectate_random_player", f"spectate @r[scores={{{ns}.mi.in_game=1}},gamemode=!spectator] @s")

	write_versioned_function("missions/actual_respawn", f"""
gamemode adventure @s

function {ns}:v{version}/missions/respawn_tp
scoreboard players set @s {ns}.mi.died_here 0

# The stamina system owns the hunger bar.
scoreboard players set @s {ns}.stam_seen 0

# Lost on death.
function {ns}:v{version}/multiplayer/apply_class

item replace entity @s hotbar.3 with compass[custom_data={{{ns}:{{compass:true}}}}]

execute if data storage {ns}:missions game.map.respawn_commands[0] at @s run function {ns}:v{version}/shared/run_respawn_commands {{mode:"missions"}}

# Run as the respawning player.
function {ns}:v{version}/shared/maps/call_script_at_base {{mode:"missions",script:"respawn"}}
""")

