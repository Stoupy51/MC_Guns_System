""" Simulated death, the spectate flow, kill messages and win conditions. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....config.stats.keys import REMAINING_BULLETS
from ...core.death_messages import KillCopy, kill_icon_lines, write_death_messages
from ...helpers.probes import Probe
from ...helpers.text import Text
from ...helpers.titles import TitleTimes
from ...progression.awards import MP_AWARDS
from ..gamemodes.base import DEFEAT, TEAMS, VICTORY, team_score_text
from ..gamemodes.dispatch import gm_dispatch


# Functions
def write_death_and_kills() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# Run as the victim when lethal damage is intercepted (bullet, projectile) or on an OOB kill; mgs:input with.attacker may be absent.

	write_versioned_function("multiplayer/simulate_death", f"""
# A second bullet, OOB or vanilla death in the same tick.
execute if score @s {ns}.mp.spectate_timer matches 1.. run return 0
execute if entity @s[gamemode=spectator] run return 0

# Healed so the player never really dies.
effect give @s instant_health 1 10 true
scoreboard players add @s {ns}.mp.deaths 1
scoreboard players add @s {ns}.st.mp.deaths 1

# `{ns}:input with` is shared scratch that the signals below reuse (Scavenger refills, lore rewrites clear it),
# so the branch is decided on a score taken now and the signals get a private copy.
execute store success score #mp_death_attacked {ns}.data if data storage {ns}:input with.attacker
data modify storage {ns}:temp _mp_death set from storage {ns}:input with

# raycast/apply_damage sets `input with.headshot`. Read into a score because the key is absent for non-bullet deaths,
# and a macro naming a missing key fails the whole function.
scoreboard players set #mp_kill_headshot {ns}.data 0
execute store result score #mp_kill_headshot {ns}.data run data get storage {ns}:temp _mp_death.headshot

# Hit effects, hitmarker and DPS, for bullet hits.
execute if data storage {ns}:temp _mp_death.amount run function #{ns}:signals/damage with storage {ns}:temp _mp_death

{kill_icon_lines("_mp_death")}
execute if score #mp_death_attacked {ns}.data matches 1 run function {ns}:v{version}/multiplayer/simulate_death_fire_kill with storage {ns}:temp _mp_death

# No attacker: a random self-death message.
execute if score #mp_death_attacked {ns}.data matches 0 run function {ns}:v{version}/multiplayer/random_death_message

execute at @s run function {ns}:v{version}/multiplayer/death_animation

# Shared with vanilla deaths (on_respawn).
function {ns}:v{version}/multiplayer/enter_death_spectate
""")

	## Run as the dying player; the caller may tag {ns}.temp_killer. Used by simulate_death and on_respawn.
	write_versioned_function("multiplayer/enter_death_spectate", f"""
# A stuck grenade stays where the player died instead of following them to their respawn.
scoreboard players reset @s {ns}.stuck_id

# First, while the gun is still held: it can be picked up for 30 s.
execute at @s run function {ns}:v{version}/multiplayer/drop_held_weapon

# 3 s of watching their killer. S&D has no respawn, and its dead watch their own team instead: they would give the killer's position away.
gamemode spectator @s
# A simulated death keeps the effects of a flashbang.
effect clear @s darkness
effect clear @s blindness
scoreboard players set @s {ns}.mp.spectate_timer 60
execute if data storage {ns}:multiplayer game{{gamemode:"snd"}} run function {ns}:v{version}/multiplayer/gamemodes/snd/on_death
execute unless data storage {ns}:multiplayer game{{gamemode:"snd"}} run spectate @p[tag={ns}.temp_killer,gamemode=!spectator] @s
execute unless data storage {ns}:multiplayer game{{gamemode:"snd"}} unless entity @a[tag={ns}.temp_killer] run function {ns}:v{version}/multiplayer/spectate_random_player
tag @a[tag={ns}.temp_killer] remove {ns}.temp_killer

# The deciding kill's victim keeps the result of the match on screen.
execute if score #mp_end_tick {ns}.data matches 1.. run return 0

{TitleTimes.RESPAWN.cmd()}
title @s title ["☠"]
title @s subtitle [{{"text":"Respawning in 3 seconds...","color":"gray"}}]
execute if data storage {ns}:multiplayer game{{gamemode:"snd"}} run title @s subtitle [{{"text":"Respawning next round","color":"gray"}}]
execute at @s run playsound minecraft:entity.player.hurt ambient @s
""")

	## Run as the victim, at them: a simulated death has no vanilla animation, so a copy of them dies in their place.
	## A mannequin drops nothing on death, so the copy cannot duplicate the gun or the armor.
	write_versioned_function("multiplayer/death_animation", f"""
summon minecraft:mannequin ~ ~ ~ {{hide_description:true,Tags:["{ns}.death_mannequin","{ns}.kc_new"]}}
data modify entity @n[type=minecraft:mannequin,tag={ns}.death_mannequin] Rotation set from entity @s Rotation
function {ns}:v{version}/multiplayer/kill_cam/dress_puppet

kill @n[type=minecraft:mannequin,tag={ns}.death_mannequin]
""")

	## Run as each player at the start of a match: a client downloads a skin the first time it draws it, so every skin is drawn once before any death needs it.
	write_versioned_function("multiplayer/preload_skin", f"""
summon minecraft:mannequin ~ ~ ~ {{hide_description:true,Silent:true,NoGravity:true,Invulnerable:true,attributes:[{{id:"minecraft:scale",base:0.05d}}],Tags:["{ns}.skin_preload","{ns}.skin_new"]}}
loot replace entity @n[type=minecraft:mannequin,tag={ns}.skin_new] weapon.mainhand loot {ns}:get_username
data modify entity @n[type=minecraft:mannequin,tag={ns}.skin_new] profile set from entity @n[type=minecraft:mannequin,tag={ns}.skin_new] equipment.mainhand.components."minecraft:profile"
item replace entity @n[type=minecraft:mannequin,tag={ns}.skin_new] weapon.mainhand with minecraft:air
tag @n[type=minecraft:mannequin,tag={ns}.skin_new] remove {ns}.skin_new
""")
	write_versioned_function("multiplayer/clear_skin_preload", f"""
kill @e[type=minecraft:mannequin,tag={ns}.skin_preload]
""")

	## Run as the victim; $(attacker) is the attacker selector.
	write_versioned_function("multiplayer/simulate_death_fire_kill", f"""
$tag $(attacker) add {ns}.temp_killer

# The victim tagged as killer: self-damage.
execute if entity @s[tag={ns}.temp_killer] run tag @s remove {ns}.temp_killer
execute unless entity @a[tag={ns}.temp_killer] run return run function {ns}:v{version}/multiplayer/random_self_kill_message

tag @s add {ns}.temp_victim
$execute as $(attacker) run function #{ns}:signals/on_kill
function {ns}:v{version}/multiplayer/random_kill_message
tag @s remove {ns}.temp_victim
""")

	## Captures the gun in hotbar.1 or 2 (hotbar.0 is the knife); the drop itself lives in core/weapon_drop, shared with mission enemies.
	write_versioned_function("multiplayer/drop_held_weapon", f"""
execute store result score #drop_sel {ns}.data run data get entity @s SelectedItemSlot
execute unless score #drop_sel {ns}.data matches 1..2 run scoreboard players set #drop_sel {ns}.data 1
execute if score #drop_sel {ns}.data matches 1 unless items entity @s hotbar.1 *[custom_data~{{{ns}:{{gun:true}}}}] run return 0
execute if score #drop_sel {ns}.data matches 2 unless items entity @s hotbar.2 *[custom_data~{{{ns}:{{gun:true}}}}] run return 0

# Its bullets go back on it from the scores. Without its inventory Slot tag, it fits an item_display or item entity.
function {ns}:v{version}/ammo/update_old_weapon
execute if score #drop_sel {ns}.data matches 1 run {Probe.item("hotbar.1")}
execute if score #drop_sel {ns}.data matches 2 run {Probe.item("hotbar.2")}
data modify storage {ns}:temp _dropw set from entity {Probe.ITEM_DISPLAY} item

# The bullet count lives in the score; <= 0 makes the drop use half a magazine.
scoreboard players operation #drop_ammo {ns}.data = @s {ns}.{REMAINING_BULLETS}
function {ns}:v{version}/shared/drops/drop
""")

	others: str = f"@a[scores={{{ns}.mp.in_game=1..}},tag=!{ns}.temp_killer]"
	killer: str = Text.player(ns, f"@a[tag={ns}.temp_killer]")
	write_death_messages("multiplayer", f"@a[scores={{{ns}.mp.in_game=1..}}]", [
		KillCopy(audience=others, killer=killer),
		# The killer's own line says what the kill was worth.
		KillCopy(audience=f"@a[tag={ns}.temp_killer]", killer=killer, kill_xp=MP_AWARDS["kill"].amount, headshot_xp=MP_AWARDS["headshot"].amount),
	])

	## Dispatched to the gamemode.
	write_versioned_function("multiplayer/on_kill_signal", f"""
execute unless data storage {ns}:multiplayer game{{state:"active"}} run return fail
execute unless score @s {ns}.mp.in_game matches 1 run return fail

# Only a player is worth a point: the signal also fires for a mob.
execute unless entity @a[tag={ns}.temp_victim] run return fail

# The match is decided: a later kill of the same tick scores nothing and reaches no win path.
execute if score #mp_end_tick {ns}.data matches 1.. run return fail

{gm_dispatch(ns, version, "on_kill", ret=True)}
""", tags=[f"{ns}:signals/on_kill"])

	## Shared by TDM, DOM and HP.
	write_versioned_function("multiplayer/check_team_win", f"""
execute store result score #score_limit {ns}.data run data get storage {ns}:multiplayer game.score_limit
# A Domination score tick can take both teams over the limit: level there, the match goes on until one leads.
execute if score #red {ns}.mp.team >= #score_limit {ns}.data if score #red {ns}.mp.team > #blue {ns}.mp.team run return run function {ns}:v{version}/multiplayer/team_wins {{team:"Red"}}
execute if score #blue {ns}.mp.team >= #score_limit {ns}.data if score #blue {ns}.mp.team > #red {ns}.mp.team run function {ns}:v{version}/multiplayer/team_wins {{team:"Blue"}}
""")

	## The winner is always the team ahead.
	results: str = "\n".join(
		f"execute if score #{color} {ns}.mp.team > #{TEAMS[3 - team][1]} {ns}.mp.team run title @a[scores={{{ns}.mp.in_game=1,{ns}.mp.team={reader}}}] title {title}"
		for team, (_, color) in TEAMS.items()
		for reader, title in ((team, VICTORY), (3 - team, DEFEAT))
	)
	write_versioned_function("multiplayer/team_wins", f"""
$tellraw @a[scores={{{ns}.mp.in_game=1..}}] ["","🏆 ",{{"text":"$(team) Team Wins!","color":"gold","bold":true}}]
{TitleTimes.BANNER.cmd(f"@a[scores={{{ns}.mp.in_game=1..}}]")}
title @a[scores={{{ns}.mp.in_game=1..}}] subtitle {team_score_text()}
{results}
$title @a[scores={{{ns}.mp.in_game=2}}] title {{"text":"$(team) Team Wins!","color":"gold","bold":true}}

function {ns}:v{version}/multiplayer/request_end
""")

