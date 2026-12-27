""" Grenade flight: movement, bouncing, the semtex stick and following a stuck target. """
# Imports
from stewbeet import Conventions, Mem, write_versioned_function

from ....config.stats.keys import GRENADE_TYPE, PROJECTILE_GRAVITY
from ...helpers.probes import Probe


# Functions
def write_grenade_flight() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_versioned_function("grenade/tick", f"""
# Stuck (semtex on a surface) or in its smoke or flash phase.
execute if entity @s[tag={ns}.grenade_stuck] run return run function {ns}:v{version}/grenade/tick_stuck
execute if entity @s[tag={ns}.grenade_active_effect] run return run function {ns}:v{version}/grenade/tick_effect

# Tumble in proportion to speed, so it stops spinning as it comes to rest.
# #gr_speed = |vx| + |vy| + |vz|, in thousandths of a block per tick.
scoreboard players operation #gr_speed {ns}.data = @s bs.vel.x
execute if score #gr_speed {ns}.data matches ..-1 run scoreboard players operation #gr_speed {ns}.data *= #minus_one {ns}.data
scoreboard players operation #gr_sv {ns}.data = @s bs.vel.y
execute if score #gr_sv {ns}.data matches ..-1 run scoreboard players operation #gr_sv {ns}.data *= #minus_one {ns}.data
scoreboard players operation #gr_speed {ns}.data += #gr_sv {ns}.data
scoreboard players operation #gr_sv {ns}.data = @s bs.vel.z
execute if score #gr_sv {ns}.data matches ..-1 run scoreboard players operation #gr_sv {ns}.data *= #minus_one {ns}.data
scoreboard players operation #gr_speed {ns}.data += #gr_sv {ns}.data

# About 0.44 rad per block/tick of speed, in 1e-4 rad units; no update at rest, nor for the monkey, which stays upright.
scoreboard players operation #gr_speed {ns}.data *= #44 {ns}.data
scoreboard players operation #gr_speed {ns}.data /= #10 {ns}.data
execute if score #gr_speed {ns}.data matches 1.. unless entity @s[tag={ns}.monkey_bomb] run function {ns}:v{version}/grenade/spin_tick

execute store result score #proj_gravity {ns}.data run data get entity @s data.config.{PROJECTILE_GRAVITY}
scoreboard players operation @s bs.vel.y -= #proj_gravity {ns}.data

# Bookshelf move with collision: damped_bounce (frag, smoke, flash) or stick (semtex, web).
execute if data entity @s data.config{{{GRENADE_TYPE}:"semtex"}} run return run function {ns}:v{version}/grenade/move_semtex
execute if data entity @s data.config{{{GRENADE_TYPE}:"web"}} run return run function {ns}:v{version}/grenade/move_semtex
function #bs.move:apply_vel {{scale:0.001,with:{{blocks:true,entities:false,ignored_blocks:"#{ns}:v{version}/projectile_pass_through",on_collision:"function {ns}:v{version}/grenade/on_bounce"}}}}

# white_smoke, which the shader marker detection does not mistake for a marker. A dancing monkey is not to be hidden by it.
execute unless entity @s[tag={ns}.monkey_plays] run particle white_smoke ~ ~ ~ 0.05 0.05 0.05 0.01 1 force @a[distance=..64]

# Attraction (taunt and aggro pulses); does nothing outside zombies.
execute if entity @s[tag={ns}.monkey_bomb] at @s run function {ns}:v{version}/zombies/monkey/tick

scoreboard players operation @s {ns}.data -= #tick_delta {ns}.data

# Where the move above left it.
execute if score @s {ns}.data matches ..0 at @s run function {ns}:v{version}/grenade/detonate
""")

	## Semtex sticks instead of bouncing.
	write_versioned_function("grenade/move_semtex", f"""
# Sticks to the first surface or entity; its thrower is left out while it leaves their hands.
scoreboard players remove @s {ns}.grenade_launch 1
execute if score @s {ns}.grenade_launch matches 0.. run function {ns}:v{version}/projectile/tag_shooter
function #bs.move:apply_vel {{scale:0.001,with:{{blocks:true,entities:"!{ns}.temp_shooter",ignored_blocks:"#{ns}:v{version}/projectile_pass_through",on_collision:"function {ns}:v{version}/grenade/on_stick"}}}}
tag @e[tag={ns}.temp_shooter] remove {ns}.temp_shooter

# white_smoke, which the shader marker detection does not mistake for a marker.
particle white_smoke ~ ~ ~ 0.05 0.05 0.05 0.01 1 force @a[distance=..64]

scoreboard players operation @s {ns}.data -= #tick_delta {ns}.data

execute if score @s {ns}.data matches ..0 at @s run function {ns}:v{version}/grenade/detonate
""")

	## Frag, smoke, flash and monkey.
	write_versioned_function("grenade/on_bounce", f"""
function #bs.move:callback/damped_bounce

playsound minecraft:entity.item.pickup player @a[distance=..32] ~ ~ ~ 0.5 0.5
execute if entity @s[tag={ns}.monkey_bomb] run function {ns}:v{version}/zombies/monkey/on_bounce
""")

	## Semtex.
	write_versioned_function("grenade/on_stick", f"""
function #bs.move:callback/stick

# The tick skips movement.
tag @s add {ns}.grenade_stuck

# hit_flag -1 is an entity.
execute if score $move.hit_flag bs.lambda matches -1 run tag @s add {ns}.stuck_to_entity

# A web grenade bursts at once on a mob hit, but waits its fuse on a surface.
execute if score $move.hit_flag bs.lambda matches -1 if data entity @s data.config{{{GRENADE_TYPE}:"web"}} at @s run return run function {ns}:v{version}/grenade/detonate

playsound minecraft:block.honey_block.place player @a[distance=..32] ~ ~ ~ 1 1.2
""")

	## Pairs grenade and entity through a unique score id, on the tick after the hit: the grenade has reached its target by then.
	target: str = f"type=!#{ns}:ignore,tag=!{ns}.grenade,tag=!{ns}.slow_bullet,{Conventions.GLOBAL_KILL.avoid},nbt=!{{Invulnerable:true}}"
	write_versioned_function("grenade/stick_to_entity", f"""
scoreboard players set #stuck_target {ns}.data 0

# The one it touches: its hitbox meets both boxes, which only share a tenth of a block around the grenade. Else the nearest, if it just stepped away.
execute positioned ~-0.05 ~-0.05 ~-0.05 as @e[{target},dx=0,dy=0,dz=0] positioned ~-0.9 ~-0.9 ~-0.9 if entity @s[dx=0,dy=0,dz=0] run function {ns}:v{version}/grenade/pair_with_grenade
execute if score #stuck_target {ns}.data matches 0 positioned ~ ~-1 ~ as @n[{target},distance=..2] run function {ns}:v{version}/grenade/pair_with_grenade
execute if score #stuck_target {ns}.data matches 0 run return run tag @s remove {ns}.stuck_to_entity

scoreboard players operation @s {ns}.stuck_id = #stuck_target {ns}.data

# Where it hit, from the feet of its target.
{Probe.pos()}
execute store result score #stuck_x {ns}.data run data get storage {ns}:temp _probe_pos[0] 1000
execute store result score #stuck_y {ns}.data run data get storage {ns}:temp _probe_pos[1] 1000
execute store result score #stuck_z {ns}.data run data get storage {ns}:temp _probe_pos[2] 1000
execute store result entity @s data.stuck_at.x double 0.001 run scoreboard players operation #stuck_x {ns}.data -= #target_x {ns}.data
execute store result entity @s data.stuck_at.y double 0.001 run scoreboard players operation #stuck_y {ns}.data -= #target_y {ns}.data
execute store result entity @s data.stuck_at.z double 0.001 run scoreboard players operation #stuck_z {ns}.data -= #target_z {ns}.data
""")
	write_versioned_function("grenade/pair_with_grenade", f"""
execute if score #stuck_target {ns}.data matches 1.. run return 0

# Every grenade on the same target shares its id.
execute unless score @s {ns}.stuck_id matches 1.. store result score @s {ns}.stuck_id run scoreboard players add #semtex_id {ns}.data 1
scoreboard players operation #stuck_target {ns}.data = @s {ns}.stuck_id

{Probe.pos()}
execute store result score #target_x {ns}.data run data get storage {ns}:temp _probe_pos[0] 1000
execute store result score #target_y {ns}.data run data get storage {ns}:temp _probe_pos[1] 1000
execute store result score #target_z {ns}.data run data get storage {ns}:temp _probe_pos[2] 1000
""")

	write_versioned_function("grenade/tick_stuck", f"""
execute if entity @s[tag={ns}.stuck_to_entity] unless score @s {ns}.stuck_id matches 1.. run function {ns}:v{version}/grenade/stick_to_entity
execute if entity @s[tag={ns}.stuck_to_entity] run function {ns}:v{version}/grenade/follow_entity

scoreboard players operation @s {ns}.data -= #tick_delta {ns}.data

# Blinking before the blast.
particle small_flame ~ ~0.3 ~ 0 0 0 0 1 force @a[distance=..32]

execute if score @s {ns}.data matches ..0 at @s run function {ns}:v{version}/grenade/detonate
""")

	write_versioned_function("grenade/follow_entity", f"""
tag @s add {ns}.tp_me

scoreboard players operation #my_stuck {ns}.data = @s {ns}.stuck_id

data modify storage {ns}:temp _stuck_at set from entity @s data.stuck_at
execute as @e[scores={{{ns}.stuck_id=1..}},tag=!{ns}.grenade] if score @s {ns}.stuck_id = #my_stuck {ns}.data at @s run function {ns}:v{version}/grenade/carry with storage {ns}:temp _stuck_at

tag @s remove {ns}.tp_me
""")
	write_versioned_function("grenade/carry", f"$tp @e[type=item_display,tag={ns}.tp_me] ~$(x) ~$(y) ~$(z)")

