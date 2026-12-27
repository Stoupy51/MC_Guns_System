""" Game hooks, the per-round reset and the Carpenter power-up repair. """
# Imports
from stewbeet import Mem, write_versioned_function

# Constants
NEAR_RANGE: int = 16
""" Blocks around a zombie or a player within which a barricade runs: its radius, plus the drop to the floor it detects from. """
NEAR_MAX_RADIUS: int = 4
""" A barricade with a larger radius runs every tick, wherever everybody is. """


# Functions
def write_barricade_hooks() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	mark_near: str = f"run tag @e[type=minecraft:block_display,tag={ns}.barricade_display,distance=..{NEAR_RANGE}] add {ns}.barricade_near"
	write_versioned_function("zombies/game_tick", f"""
# Speeds frozen last tick are restored first.
execute as @e[tag={ns}.zombie_round,tag={ns}.barricade_frozen] run function {ns}:v{version}/zombies/barricades/restore_zombie_speed

# Only the barricades somebody can act on are run, as a map has hundreds of them.
execute at @e[tag={ns}.zombie_round] {mark_near}
execute at @a[scores={{{ns}.zb.in_game=1}}] {mark_near}
execute at @e[type=minecraft:mannequin,tag={ns}.downed_mannequin] {mark_near}
execute as @e[type=minecraft:block_display,tag={ns}.barricade_near] at @s run function {ns}:v{version}/zombies/barricades/tick

# One being torn off or repaired stays, to free its zombie or player once they are far away.
tag @e[type=minecraft:block_display,tag={ns}.barricade_near,scores={{{ns}.zb.barricade.r_timer=0,{ns}.zb.barricade.rp_timer=0,{ns}.zb.barricade.radius=..{NEAR_MAX_RADIUS}}}] remove {ns}.barricade_near

# Every 5 s, since local light can change (doors, power, placed lights).
scoreboard players add #barricade_bright_timer {ns}.data 1
execute if score #barricade_bright_timer {ns}.data matches 100.. run scoreboard players set #barricade_bright_timer {ns}.data 0
execute if score #barricade_bright_timer {ns}.data matches 0 as @e[type=minecraft:block_display,tag={ns}.barricade_display] at @s run function {ns}:v{version}/zombies/barricades/compute_brightness
""")

	write_versioned_function("zombies/preload_complete", f"""
execute if data storage {ns}:zombies game.map.barricades[0] run function {ns}:v{version}/zombies/barricades/setup
""")

	write_versioned_function("zombies/barricades/on_round_start", f"""
scoreboard players set @a {ns}.zb.barricade_repairs 0
""", tags=[f"{ns}:zombies/on_round_start"])

	## zombies_entity cleanup removes the entities; only tags on living ones remain.
	write_versioned_function("zombies/stop", f"""
tag @e[tag={ns}.barricade_removing] remove {ns}.barricade_removing
""")
	write_versioned_function("zombies/reset_player", f"""
tag @s remove {ns}.barricade_repairing
scoreboard players reset @s {ns}.zb.barricade_repairs
""")

	## Carpenter.
	write_versioned_function("zombies/barricades/repair_all", f"""
execute as @e[type=minecraft:block_display,tag={ns}.barricade_display,scores={{{ns}.zb.barricade.state=1}}] at @s run function {ns}:v{version}/zombies/barricades/instant_repair
""")

	## Run as the barricade display, at it.
	write_versioned_function("zombies/barricades/instant_repair", f"""
scoreboard players set @s {ns}.zb.barricade.state 0

scoreboard players set @s {ns}.zb.barricade.repairing_id 0
scoreboard players set @s {ns}.zb.barricade.removing_id 0

# Release any zombie or player acting on it.
tag @e[tag={ns}.barricade_removing,scores={{{ns}.zb.barricade.removing_id=1..}}] remove {ns}.barricade_removing
tag @a[tag={ns}.barricade_repairing] remove {ns}.barricade_repairing

# Collision and visibility back.
data modify entity @s block_state set from entity @s data.block_enabled

# One slam per barricade: Carpenter reads as the whole map boarded up at once. No budget, it is rare and lasts one tick.
particle minecraft:happy_villager ~ ~ ~ 0.5 0.5 0.5 0.05 10 normal
playsound {ns}:zombies/barricade/slam block @a[distance=..32] ~ ~ ~ 1.0 1.0
""")

