""" Domination: capture and hold lettered points (A to E) for score over time. """
# Imports
from dataclasses import dataclass

from ...helpers import MGS_TAG
from ...progression import Xp
from .base import GameModeVariant
from .zone_art import DASHES, DISC, RING
from .zones import BLOCKS_AT_SCALE_1, BLUE, LABEL, RED, letter_lines, summon_shape, summon_waypoint, summon_zone

# Constants
CAPTURE_RADIUS: int = 5
CAPTURE_STEP: int = 2
""" Progress gained each tick, out of 100. """

# Classes
@dataclass(frozen=True)
class Side:
	""" One team's end of the capture progress, which goes from -100 to 100. """
	team: int
	name: str
	color: str
	step: str
	end: int
	past_end: str
	past_zero: str
	pitch: float
	""" Of the bell heard when it takes a point. """


SIDES: tuple[Side, ...] = (
	Side(team=1, name="Red", color="red", step="add", end=100, past_end="101..", past_zero="0..", pitch=1.2),
	Side(team=2, name="Blue", color="blue", step="remove", end=-100, past_end="..-101", past_zero="..0", pitch=0.8),
)


class Domination(GameModeVariant):
	""" Domination: capture and hold lettered points to earn score over time. """

	key = "dom"

	def generate(self) -> None:
		ns: str = self.ns
		version: str = self.version

		self.sub("setup", f"""
tellraw @a[scores={{{ns}.mp.in_game=1..}}] [{MGS_TAG},{{"text":"Domination! Capture and hold zones to earn points!","color":"yellow"}}]

function {ns}:v{version}/shared/load_base_coordinates {{mode:"multiplayer"}}

# Labels A, B, C, ...
scoreboard players set #dom_zone_idx {ns}.data 0
data modify storage {ns}:temp _dom_iter set from storage {ns}:multiplayer game.map.domination
execute if data storage {ns}:temp _dom_iter[0] run function {ns}:v{version}/multiplayer/gamemodes/dom/summon_point
scoreboard players set @e[type=minecraft:marker,tag={ns}.dom_point] {ns}.mp.zone_holder 0

# Score every 5 s.
scoreboard players set #dom_score_timer {ns}.data 100
""")

		self.sub("summon_point", f"""
execute store result score #rx {ns}.data run data get storage {ns}:temp _dom_iter[0][0]
execute store result score #ry {ns}.data run data get storage {ns}:temp _dom_iter[0][1]
execute store result score #rz {ns}.data run data get storage {ns}:temp _dom_iter[0][2]

scoreboard players operation #rx {ns}.data += #gm_base_x {ns}.data
scoreboard players operation #ry {ns}.data += #gm_base_y {ns}.data
scoreboard players operation #rz {ns}.data += #gm_base_z {ns}.data

execute store result storage {ns}:temp _dom_pos.x double 1 run scoreboard players get #rx {ns}.data
execute store result storage {ns}:temp _dom_pos.y double 1 run scoreboard players get #ry {ns}.data
execute store result storage {ns}:temp _dom_pos.z double 1 run scoreboard players get #rz {ns}.data

{letter_lines("#dom_zone_idx", "_dom_pos")}
scoreboard players add #dom_zone_idx {ns}.data 1

function {ns}:v{version}/multiplayer/gamemodes/dom/summon_point_at with storage {ns}:temp _dom_pos

data remove storage {ns}:temp _dom_iter[0]
execute if data storage {ns}:temp _dom_iter[0] run function {ns}:v{version}/multiplayer/gamemodes/dom/summon_point
""")

		self.sub("summon_point_at", f"""
$summon minecraft:marker $(x) $(y) $(z) {{Tags:["{ns}.dom_point","{ns}.multiplayer_entity","{ns}.dom_label_$(label)"],data:{{label:"$(label)"}}}}
{summon_waypoint("dom_label")}
{summon_zone("dom_label", (RING, DASHES), 2 * CAPTURE_RADIUS)}
{summon_shape(f'"{ns}.dom_label"', DISC, 0, RED, layer=2)}
""")

		self.sub("tick", f"""
execute as @e[type=minecraft:marker,tag={ns}.dom_point] at @s run function {ns}:v{version}/multiplayer/gamemodes/dom/point_tick

scoreboard players operation #dom_score_timer {ns}.data -= #tick_delta {ns}.data
execute if score #dom_score_timer {ns}.data matches ..0 run function {ns}:v{version}/multiplayer/gamemodes/dom/score_tick
execute if score #dom_score_timer {ns}.data matches ..0 run scoreboard players set #dom_score_timer {ns}.data 100
""")

		## Run as each point, at it.
		self.sub("point_tick", f"""
execute store result score #dom_red {ns}.data if entity {self.standing(1)}
execute store result score #dom_blue {ns}.data if entity {self.standing(2)}

# A team alone on the point pulls the progress to its end.
execute if score #dom_red {ns}.data matches 1.. if score #dom_blue {ns}.data matches 0 unless score @s {ns}.mp.dom_progress matches 100 run function {ns}:v{version}/multiplayer/gamemodes/dom/capture_red
execute if score #dom_blue {ns}.data matches 1.. if score #dom_red {ns}.data matches 0 unless score @s {ns}.mp.dom_progress matches -100 run function {ns}:v{version}/multiplayer/gamemodes/dom/capture_blue

scoreboard players operation #zone_holder {ns}.data = @s {ns}.mp.dom_owner
execute if score #dom_red {ns}.data matches 1.. if score #dom_blue {ns}.data matches 1.. run scoreboard players set #zone_holder {ns}.data 3
function {ns}:v{version}/multiplayer/gamemodes/zones/show_holder
""")

		for side in SIDES:
			self.sub(f"capture_{side.color}", f"""
scoreboard players {side.step} @s {ns}.mp.dom_progress {CAPTURE_STEP}
execute if score @s {ns}.mp.dom_progress matches {side.past_end} run scoreboard players set @s {ns}.mp.dom_progress {side.end}

# Halfway, the other team loses the point.
execute if score @s {ns}.mp.dom_owner matches {3 - side.team} if score @s {ns}.mp.dom_progress matches {side.past_zero} run function {ns}:v{version}/multiplayer/gamemodes/dom/neutralize_{side.color}
execute if score @s {ns}.mp.dom_progress matches {side.end} unless score @s {ns}.mp.dom_owner matches {side.team} run function {ns}:v{version}/multiplayer/gamemodes/dom/take_{side.color}

function {ns}:v{version}/multiplayer/gamemodes/dom/show_progress
""")

			neutralized: str = f'{MGS_TAG},{{"text":"Point ","color":"yellow"}},{LABEL},{{"text":" neutralized!","color":"yellow"}}'
			self.sub(f"neutralize_{side.color}", f"""
scoreboard players set @s {ns}.mp.dom_owner 0
{Xp.announce("mp", "dom_neutralize", neutralized, self.standing(side.team))}
playsound minecraft:block.note_block.bass player @a[scores={{{ns}.mp.in_game=1..}}] ~ ~ ~ 1 0.5
""")

			taken: str = f'{MGS_TAG},{{"text":"{side.name}","color":"{side.color}"}},{{"text":" captured point ","color":"yellow"}},{LABEL},{{"text":"!","color":"yellow"}}'
			self.sub(f"take_{side.color}", f"""
scoreboard players set @s {ns}.mp.dom_owner {side.team}
{Xp.announce("mp", "dom_capture", taken, self.standing(side.team))}
playsound minecraft:block.note_block.bell player @a[scores={{{ns}.mp.in_game=1..}}] ~ ~ ~ 1 {side.pitch}
""")

		## The disc fills the ring with the progress, in the color of the team it leans to. A negative scale only turns it half a circle.
		self.sub("show_progress", f"""
data modify storage {ns}:temp _dom_disc.color set value "{RED}"
execute if score @s {ns}.mp.dom_progress matches ..-1 run data modify storage {ns}:temp _dom_disc.color set value "{BLUE}"
execute store result storage {ns}:temp _dom_disc.scale float {2 * CAPTURE_RADIUS / BLOCKS_AT_SCALE_1 / 100} run scoreboard players get @s {ns}.mp.dom_progress
function {ns}:v{version}/multiplayer/gamemodes/dom/set_disc with storage {ns}:temp _dom_disc
""")
		self.sub("set_disc", f"""
$data merge entity @n[type=minecraft:text_display,tag={ns}.zone_{DISC.name},distance=..1] {{start_interpolation:0,interpolation_duration:2,text:{{color:"#$(color)"}},transformation:{{scale:[$(scale)f,$(scale)f,1.0f]}}}}
""")

		## +1 per owned point.
		self.sub("score_tick", f"""
execute store result score #dom_r {ns}.data if entity @e[type=minecraft:marker,tag={ns}.dom_point,scores={{{ns}.mp.dom_owner=1}}]
execute store result score #dom_b {ns}.data if entity @e[type=minecraft:marker,tag={ns}.dom_point,scores={{{ns}.mp.dom_owner=2}}]

scoreboard players operation #red {ns}.mp.team += #dom_r {ns}.data
scoreboard players operation #blue {ns}.mp.team += #dom_b {ns}.data
function #bs.sidebar:refresh {{objective:"{ns}.sidebar"}}

# XP for standing on a held point, once per point per 5 s.
execute as @e[type=minecraft:marker,tag={ns}.dom_point,scores={{{ns}.mp.dom_owner=1}}] at @s run {Xp.give("mp", "dom_hold", self.standing(1))}
execute as @e[type=minecraft:marker,tag={ns}.dom_point,scores={{{ns}.mp.dom_owner=2}}] at @s run {Xp.give("mp", "dom_hold", self.standing(2))}

function {ns}:v{version}/multiplayer/check_team_win
""")

		self.write_team_kill()

		self.sub("cleanup", f"""
kill @e[tag={ns}.dom_point]
kill @e[tag={ns}.dom_label]
""")

	def standing(self, team: int) -> str:
		""" Selector of a team's living players on the point at the current position. """
		return f"@a[distance=..{CAPTURE_RADIUS},gamemode=!spectator,scores={{{self.ns}.mp.in_game=1,{self.ns}.mp.team={team}}}]"


# Functions
def generate_domination() -> None:
	""" Module-level entry point (preserved signature); delegates to :class:`Domination`. """
	Domination()()

