""" Monkey Bomb (zombies-only tactical, hotbar.6).

Thrown through the grenade framework (grenade_type "monkey_bomb", frag blast); this module owns its music and the zombie attraction.
It lands upright, then hops around and claps its cymbals while its tune plays, by swapping its two models, and screams as it bursts.
Every half-second the monkey redirects nearby zombies through the escort taxi: escorted ones by flagging their trader, the rest with a new escort.
On arrival a zombie holds, frozen: the monkey has no aggro of its own, so a released zombie would walk straight back to the player.
Everything reverts once the monkey is gone.

Special rounds are left out: their packs outrun the escort trader.
"""
# Imports
import math
from dataclasses import dataclass

from stewbeet import Mem, write_load_file, write_versioned_function

from ....config.stats.keys import GRENADE_TYPE
from .escort.shared import MONKEY_RELEASE

# Constants
MONKEY_ATTRACT_RADIUS: int = 40
""" How far a thrown monkey pulls zombies; matches the enemies' 40-block follow_range. """

MONKEY_REGRAB_FLOOR: int = MONKEY_RELEASE + 2
""" Skips anything already at the monkey, which would otherwise get a taxi for a 0-block walk. """

REST_SPEED: int = 300
""" `#gr_speed` of a monkey that stopped bouncing: gravity leaves it 88 on the ground. """
SONG_TICKS: int = 152
""" Length of the tunes: the fuse starts over with them. """
MONKEY_SCALE: float = 0.7

DANCE_TICKS: int = 50
""" Length of the dance of Black Ops, which starts over until the monkey bursts. """
CLAPS: tuple[int, ...] = (0, 4, 9, 13, 18, 23, 27, 32, 36, 41, 45)
""" Ticks of the dance its cymbals clap at. """
HOP_HEIGHTS: tuple[float, ...] = (0.06, 0.19, 0.32, 0.39, 0.33, 0.12, 0.0)
""" How high it is at each tick of a hop, in blocks. It then sits until the next one. """


# Classes
@dataclass(frozen=True)
class Landing:
	""" Where a hop ends, in blocks from the spot the monkey dances on. """
	left: float
	forward: float
	turn: int
	""" Degrees turned since the dance began, clockwise ones negative. """


LANDINGS: tuple[Landing, ...] = (
	Landing(left=-0.07, forward=-0.01, turn=-57),
	Landing(left=-0.12, forward=0.13, turn=-124),
	Landing(left=0.01, forward=0.13, turn=-179),
	Landing(left=0.05, forward=0.23, turn=-262),
	Landing(left=0.0, forward=0.0, turn=-360),
)


# Functions
def generate_monkey_bomb() -> None:
	write_monkey_music()
	write_monkey_attraction()


def write_monkey_music() -> None:
	""" Write what a monkey plays: its voice in hand, the key wound up on a throw, its tune once at rest, and its scream. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version
	sounds: str = f"{ns}:zombies/monkey_bomb"

	write_load_file(f"scoreboard objectives add {ns}.monkey_beat dummy")

	# Run as a player who takes any weapon in hand.
	write_versioned_function("zombies/monkey/on_switch", f"""
execute if data storage {ns}:signals on_switch.weapon.stats{{{GRENADE_TYPE}:"monkey_bomb"}} at @s run playsound {sounds}/raise ambient @a[distance=..16] ~ ~ ~
""", tags=[f"{ns}:signals/on_switch"])

	# Run from grenade/init as the thrown grenade item_display, at the throw point, turned as the thrower.
	write_versioned_function("zombies/monkey/on_throw", f"""
# Read by the attraction hook (grenade/tick) and by cleanup.
tag @s add {ns}.monkey_bomb

# Upright on the ground, its back to the thrower.
data modify entity @s transformation.translation set value [0f,{MONKEY_SCALE / 2}f,0f]
data modify entity @s transformation.scale set value [{MONKEY_SCALE}f,{MONKEY_SCALE}f,{MONKEY_SCALE}f]
rotate @s ~ 0

playsound {sounds}/ratchet ambient @a[distance=..16] ~ ~ ~
playsound {sounds}/throw ambient @a[distance=..16] ~ ~ ~
""")

	# Run from grenade/on_bounce as the monkey, at it.
	write_versioned_function("zombies/monkey/on_bounce", f"""
execute if entity @s[tag={ns}.monkey_landed] run return 0
tag @s add {ns}.monkey_landed
playsound {sounds}/land ambient @a[distance=..24] ~ ~ ~ 1.5
""")
	write_versioned_function("zombies/monkey/start", f"""
tag @s add {ns}.monkey_plays
scoreboard players set @s {ns}.data {SONG_TICKS}
scoreboard players set @s {ns}.monkey_beat {DANCE_TICKS - 1}
playsound {sounds}/song ambient @a[distance=..48] ~ ~ ~ 3
""")

	clap_lines: str = "\n".join(
		f"execute if score @s {ns}.monkey_beat matches {beat} run return run function {ns}:v{version}/zombies/monkey/clap" for beat in CLAPS
	)
	open_lines: str = "\n".join(
		f'execute if score @s {ns}.monkey_beat matches {beat + 2} run data modify entity @s item.components."minecraft:item_model" set value "{ns}:monkey_bomb"'
		for beat in CLAPS
	)
	write_versioned_function("zombies/monkey/play", f"""
scoreboard players operation @s {ns}.monkey_beat += #tick_delta {ns}.data
execute if score @s {ns}.monkey_beat matches {DANCE_TICKS}.. run scoreboard players remove @s {ns}.monkey_beat {DANCE_TICKS}
function {ns}:v{version}/zombies/monkey/dance
{clap_lines}
{open_lines}
""")
	write_versioned_function("zombies/monkey/dance", dance_lines())
	write_versioned_function("zombies/monkey/clap", f"""
data modify entity @s item.components."minecraft:item_model" set value "{ns}:monkey_bomb_clap"
playsound {sounds}/cymbals ambient @a[distance=..32] ~ ~ ~ 2
particle minecraft:note ~ ~{MONKEY_SCALE} ~ 0.3 0.1 0.3 1 1 force @a[distance=..32]
""")

	# Run from grenade/detonate as the monkey, at it.
	write_versioned_function("zombies/monkey/burst", f"""
playsound {sounds}/explode ambient @a[distance=..48] ~ ~ ~ 3
function {ns}:v{version}/grenade/detonate_frag
""")


def dance_lines() -> str:
	""" One line per tick a dancing monkey is in the air, run as it: only what is seen moves, the zombies come to the spot. """
	ns: str = Mem.ctx.project_id
	hop_ticks: int = DANCE_TICKS // len(LANDINGS)
	lines: list[str] = []
	for hop, end in enumerate(LANDINGS):
		# The last landing is where the dance begins, a whole turn being none
		start: Landing = LANDINGS[hop - 1]
		start_turn: int = start.turn % -360
		for tick, height in enumerate(HOP_HEIGHTS, start=1):
			# On a slow server the beat skips ticks, so the landing holds until the next hop
			beats: str = f"{hop * hop_ticks + tick}" if height else f"{hop * hop_ticks + tick}..{(hop + 1) * hop_ticks}"
			done: float = tick / len(HOP_HEIGHTS)
			left, forward = start.left + (end.left - start.left) * done, start.forward + (end.forward - start.forward) * done
			angle: float = math.radians(start_turn + (end.turn - start_turn) * done)
			lines.append(
				f"execute if score @s {ns}.monkey_beat matches {beats} run return run data merge entity @s "
				f"{{start_interpolation:0,interpolation_duration:1,transformation:{{"
				f"translation:[{left:.3f}f,{MONKEY_SCALE / 2 + height:.3f}f,{forward:.3f}f],left_rotation:{{axis:[0f,1f,0f],angle:{angle:.3f}f}}}}}}"
			)
	return "\n".join(lines)


def write_monkey_attraction() -> None:
	""" Write the pull of the live monkeys on the zombies around them. """
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# Run from grenade/tick while a monkey is live.
	write_versioned_function("zombies/monkey/tick", f"""
execute if entity @s[tag={ns}.monkey_plays] run function {ns}:v{version}/zombies/monkey/play
execute if entity @s[tag={ns}.monkey_landed,tag=!{ns}.monkey_plays] if score #gr_speed {ns}.data matches ..{REST_SPEED} run function {ns}:v{version}/zombies/monkey/start

# Outside a zombies game the monkey is a long-fuse frag.
execute unless data storage {ns}:zombies game{{state:"active"}} run return 0

scoreboard players operation #monkey_phase {ns}.data = #total_tick {ns}.data
scoreboard players operation #monkey_phase {ns}.data %= #20 {ns}.data

# Twice a second, nearby zombies are sent to the monkey through the escort taxi.
execute if score #monkey_phase {ns}.data matches 0 run function {ns}:v{version}/zombies/monkey/attract
execute if score #monkey_phase {ns}.data matches 10 run function {ns}:v{version}/zombies/monkey/attract
""")

	# Not capped by MAX_ESCORTS: a monkey lives about 9 s and the whole horde should come to it.
	pull_candidates: str = (
		f"@e[tag={ns}.zombie_round,tag=!{ns}.zb_rising,tag=!{ns}.zb_escorted,"
		f"tag=!{ns}.zb_escort_failed,distance={MONKEY_REGRAB_FLOOR}..{MONKEY_ATTRACT_RADIUS}]"
	)
	write_versioned_function("zombies/monkey/attract", f"""
execute if score #zb_special_round {ns}.data matches 1 run return 0

# Zombies already escorted (stuck rescue, PaP lure) are redirected by flagging their trader.
execute as @e[tag={ns}.zombie_round,tag={ns}.zb_escorted,distance=..{MONKEY_ATTRACT_RADIUS}] at @s run function {ns}:v{version}/zombies/escort/redirect_to_monkey

# Every other zombie gets a monkey escort; zombies already at the monkey are skipped.
execute as {pull_candidates} at @s run function {ns}:v{version}/zombies/monkey/pull_one
""")

	# Run as the zombie, at it.
	write_versioned_function("zombies/monkey/pull_one", f"""
scoreboard players set #zb_escort_mode {ns}.data 1
function {ns}:v{version}/zombies/escort/start
""")

