""" Hardpoint: hold a rotating zone to score. """
# Imports
from ...helpers import MGS_TAG
from ...progression import Xp
from .base import TEAMS, GameModeVariant
from .zone_art import SQUARE
from .zones import letter_lines, summon_waypoint, summon_zone

# Constants
HILL_BLOCKS: int = 5
""" Side of the hill, a square centered on its marker. """
HOLD_XP_SECONDS: int = 5
""" Seconds inside the active hill per 1 XP.
score_tick runs once a second; paying every tick would make sitting on the hill for a ten-minute match worth
more XP than the entire kill feed, so the hold stream is throttled to a fifth of the scoring rate. """


# Classes
class Hardpoint(GameModeVariant):
	""" Hardpoint: a rotating zone; the team that exclusively holds it scores over time. """

	key = "hp"

	def generate(self) -> None:
		ns: str = self.ns
		version: str = self.version

		self.sub("setup", f"""
tellraw @a[scores={{{ns}.mp.in_game=1..}}] [{MGS_TAG},{{"text":"Hardpoint! Control the zone to score!","color":"yellow"}}]

function {ns}:v{version}/shared/load_base_coordinates {{mode:"multiplayer"}}

data modify storage {ns}:multiplayer game.hp_zones set from storage {ns}:multiplayer game.map.hardpoint

# 60 s per zone.
scoreboard players set #hp_rotate_timer {ns}.data 1200

# For the sidebar.
scoreboard players set #hp_rotate_sec {ns}.data 60

# Label of the current zone (A to E).
scoreboard players set #hp_zone_idx {ns}.data 0

# Score every second.
scoreboard players set #hp_score_timer {ns}.data 20

# XP throttles: the hold counter, and the once-per-hill capture flag that load_zone clears.
scoreboard players set #hp_xp_hold {ns}.data {HOLD_XP_SECONDS}

function {ns}:v{version}/multiplayer/gamemodes/hp/load_zone
""")

		## Summons the first zone in the list, offset from the base.
		self.sub("load_zone", f"""
# A fresh hill is uncaptured: the next side to hold it alone earns the capture bonus.
scoreboard players set #hp_xp_captured {ns}.data 0

kill @e[tag={ns}.hp_marker]
kill @e[tag={ns}.hp_label]

execute store result score #rx {ns}.data run data get storage {ns}:multiplayer game.hp_zones[0][0]
execute store result score #ry {ns}.data run data get storage {ns}:multiplayer game.hp_zones[0][1]
execute store result score #rz {ns}.data run data get storage {ns}:multiplayer game.hp_zones[0][2]
scoreboard players operation #rx {ns}.data += #gm_base_x {ns}.data
scoreboard players operation #ry {ns}.data += #gm_base_y {ns}.data
scoreboard players operation #rz {ns}.data += #gm_base_z {ns}.data
execute store result storage {ns}:temp _hp_pos.x double 1 run scoreboard players get #rx {ns}.data
execute store result storage {ns}:temp _hp_pos.y double 1 run scoreboard players get #ry {ns}.data
execute store result storage {ns}:temp _hp_pos.z double 1 run scoreboard players get #rz {ns}.data

# "HP" for maps with more than 5 zones.
data modify storage {ns}:temp _hp_pos merge value {{label:"HP",dot:"minecraft:default"}}
{letter_lines("#hp_zone_idx", "_hp_pos")}
scoreboard players add #hp_zone_idx {ns}.data 1

function {ns}:v{version}/multiplayer/gamemodes/hp/summon_marker with storage {ns}:temp _hp_pos
scoreboard players set @e[type=minecraft:marker,tag={ns}.hp_marker] {ns}.mp.zone_holder 0
scoreboard players set #zone_holder {ns}.data 0
function {ns}:v{version}/multiplayer/gamemodes/hp/sidebar
tellraw @a[scores={{{ns}.mp.in_game=1..}}] [{MGS_TAG},{{"text":"⚡ ","color":"white"}},{{"text":"Hardpoint ","color":"light_purple"}},{{"storage":"{ns}:temp","nbt":"_hp_pos.label","color":"yellow","interpret":true}},{{"text":" active!","color":"light_purple"}}]
playsound minecraft:block.note_block.chime player @a[scores={{{ns}.mp.in_game=1..}}] ~ ~ ~ 1 1.0
""")

		self.sub("summon_marker", f"""
$summon minecraft:marker $(x) $(y) $(z) {{Tags:["{ns}.hp_marker","{ns}.multiplayer_entity"]}}
{summon_waypoint("hp_label")}
{summon_zone("hp_label", (SQUARE,), HILL_BLOCKS)}
""")

		self.sub("tick", f"""
scoreboard players operation #hp_rotate_timer {ns}.data -= #tick_delta {ns}.data
execute if score #hp_rotate_timer {ns}.data matches ..0 run function {ns}:v{version}/multiplayer/gamemodes/hp/rotate

scoreboard players operation #hp_rotate_sec {ns}.data = #hp_rotate_timer {ns}.data
scoreboard players operation #hp_rotate_sec {ns}.data /= #20 {ns}.data

# The hill, from 1 block under its marker to 3 above.
tag @a remove {ns}.in_hp_zone
execute at @e[type=minecraft:marker,tag={ns}.hp_marker] positioned ~-{HILL_BLOCKS / 2} ~-1 ~-{HILL_BLOCKS / 2} run tag @a[dx={HILL_BLOCKS - 1},dy=3,dz={HILL_BLOCKS - 1},gamemode=!spectator,scores={{{ns}.mp.in_game=1}}] add {ns}.in_hp_zone

# 0 nobody, 1 red, 2 blue, 3 both.
scoreboard players set #zone_holder {ns}.data 0
execute if entity @a[tag={ns}.in_hp_zone,scores={{{ns}.mp.team=1}}] run scoreboard players add #zone_holder {ns}.data 1
execute if entity @a[tag={ns}.in_hp_zone,scores={{{ns}.mp.team=2}}] run scoreboard players add #zone_holder {ns}.data 2
execute as @e[type=minecraft:marker,tag={ns}.hp_marker] at @s run function {ns}:v{version}/multiplayer/gamemodes/zones/show_holder

scoreboard players operation #hp_score_timer {ns}.data -= #tick_delta {ns}.data
execute if score #hp_score_timer {ns}.data matches ..0 if score #zone_holder {ns}.data matches 1..2 run function {ns}:v{version}/multiplayer/gamemodes/hp/score_tick
execute if score #hp_score_timer {ns}.data matches ..0 run scoreboard players set #hp_score_timer {ns}.data 20
""")

		## Run once a second while a single team holds the hill, so everyone tagged in it is on that team.
		## The capture bonus is paid once per hill (#hp_xp_captured, cleared by load_zone) to the first side to hold it.
		inside: str = f"@a[tag={ns}.in_hp_zone]"
		self.sub("score_tick", f"""
execute at @e[type=minecraft:marker,tag={ns}.hp_marker] run playsound minecraft:block.note_block.bell player @a[scores={{{ns}.mp.in_game=1..}}] ~ ~ ~ 1 1.2
execute if score #zone_holder {ns}.data matches 1 run scoreboard players add #red {ns}.mp.team 1
execute if score #zone_holder {ns}.data matches 2 run scoreboard players add #blue {ns}.mp.team 1

execute if score #hp_xp_captured {ns}.data matches 0 if score #zone_holder {ns}.data matches 1 run function {ns}:v{version}/multiplayer/gamemodes/hp/captured_red
execute if score #hp_xp_captured {ns}.data matches 0 if score #zone_holder {ns}.data matches 2 run function {ns}:v{version}/multiplayer/gamemodes/hp/captured_blue

# Every {HOLD_XP_SECONDS} s; no message, the bar moving is the feedback.
scoreboard players remove #hp_xp_hold {ns}.data 1
{Xp.give("mp", "hp_hold", inside, guard=f"if score #hp_xp_hold {ns}.data matches ..0")}
execute if score #hp_xp_hold {ns}.data matches ..0 run scoreboard players set #hp_xp_hold {ns}.data {HOLD_XP_SECONDS}

function {ns}:v{version}/multiplayer/check_team_win
""")

		for name, color in TEAMS.values():
			captured: str = f'{MGS_TAG},{{"text":"🎯 ","color":"white"}},{{"text":"{name}","color":"{color}"}},{{"text":" captured the Hardpoint!","color":"gold"}}'
			self.sub(f"captured_{color}", f"""
scoreboard players set #hp_xp_captured {ns}.data 1
{Xp.announce("mp", "hp_capture", captured, inside)}
""")

		self.sub("rotate", f"""
data remove storage {ns}:multiplayer game.hp_zones[0]

execute unless data storage {ns}:multiplayer game.hp_zones[0] run function {ns}:v{version}/multiplayer/gamemodes/hp/reset_zones

scoreboard players set #hp_rotate_timer {ns}.data 1200
scoreboard players set #hp_rotate_sec {ns}.data 60

function {ns}:v{version}/multiplayer/gamemodes/hp/load_zone
""")

		## Cycle back to the first zone.
		self.sub("reset_zones", f"""
data modify storage {ns}:multiplayer game.hp_zones set from storage {ns}:multiplayer game.map.hardpoint
scoreboard players set #hp_zone_idx {ns}.data 0
""")

		self.write_team_kill()

		self.sub("cleanup", f"""
kill @e[tag={ns}.hp_marker]
kill @e[tag={ns}.hp_label]
tag @a remove {ns}.in_hp_zone
""")

# Functions
def generate_hardpoint() -> None:
	""" Module-level entry point (preserved signature); delegates to :class:`Hardpoint`. """
	Hardpoint()()

