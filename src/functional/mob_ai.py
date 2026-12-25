""" Gun-wielding mob AI: arms mobs with weapons and drives their firing loop. """
# Imports
from stewbeet import (
	Item,
	Mem,
	write_function,
	write_load_file,
	write_tick_file,
	write_versioned_function,
)

from ..config.catalogs import PRIMARY_WEAPONS, SECONDARY_WEAPONS
from ..config.stats.keys import (
	ACCURACY_BASE,
	CAPACITY,
	COOLDOWN,
	EXPLOSION_DAMAGE,
	GRENADE_TYPE,
	PELLET_COUNT,
	PROJECTILE_SPEED,
	RELOAD_TIME,
)

# Constants
REACTION_TICKS: dict[int, int] = {1: 20, 2: 14, 3: 8, 4: 4, 5: 2}
"""Ticks an armed mob waits between seeing its target and its first shot, by level."""

SPREAD_TENTHS: dict[int, int] = {1: 24, 2: 18, 3: 12, 4: 6, 5: 0}
"""Maximum aim error of an armed mob in tenths of a degree, by level, on top of the spread of its gun. A player is 2 degrees wide at 16 blocks."""


# Functions
def main() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_load_file(f"""
# The tick loop is skipped at 0.
scoreboard players add #armed_mob_count {ns}.data 0

scoreboard objectives add {ns}.mob.timer dummy
scoreboard objectives add {ns}.mob.active_time dummy
scoreboard objectives add {ns}.mob.sleep_time dummy
scoreboard objectives add {ns}.mob.reaction dummy
scoreboard objectives add {ns}.mob.reaction_time dummy
scoreboard objectives add {ns}.mob.spread dummy
scoreboard objectives add {ns}.mob.part dummy
""")

	write_versioned_function("mob/tick", f"""
execute unless entity @s[tag={ns}.mob_init] run function {ns}:v{version}/mob/init

execute if score @s {ns}.mob.timer matches 1.. run scoreboard players remove @s {ns}.mob.timer 1

execute if score @s {ns}.mob.timer matches 0 if entity @s[tag={ns}.mob_sleeping] run function {ns}:v{version}/mob/wake_up
execute if score @s {ns}.mob.timer matches 0 unless entity @s[tag={ns}.mob_sleeping] unless score @s {ns}.mob.sleep_time matches 0 run function {ns}:v{version}/mob/go_sleep

# Nobody sleeps under the fire of a player. The game remembers an attacker for 5 s, and a dead player is a spectator.
scoreboard players set #mob_attacked {ns}.data 0
execute store success score #mob_attacked {ns}.data on attacker if entity @s[type=player,gamemode=!spectator,gamemode=!creative]
execute if score #mob_attacked {ns}.data matches 1 if entity @s[tag={ns}.mob_sleeping] run function {ns}:v{version}/mob/wake_up

execute if score @s {ns}.cooldown matches 1.. run scoreboard players remove @s {ns}.cooldown 1

execute if entity @s[tag={ns}.mob_sleeping] run return 0
execute if score @s {ns}.cooldown matches 1.. run return 0

# Its attacker, a mob included, else the nearest player.
scoreboard players set #mob_has_target {ns}.data 0
execute on attacker unless entity @s[gamemode=!survival,gamemode=!adventure] run function {ns}:v{version}/mob/become_target
execute if score #mob_has_target {ns}.data matches 0 as @p[distance=..64,gamemode=!spectator,gamemode=!creative] run function {ns}:v{version}/mob/become_target
execute if score #mob_has_target {ns}.data matches 0 run return run tag @s remove {ns}.mob_engaged

# The damage and raycast system expects the tag.
tag @s add {ns}.ticking
function {ns}:v{version}/mob/attack
tag @s remove {ns}.ticking

# limit=1 stops the scan at the only entity that carries the tag.
tag @e[tag={ns}.target,limit=1] remove {ns}.target
""")

	write_versioned_function("mob/become_target", f"""
tag @s add {ns}.target
scoreboard players set #mob_has_target {ns}.data 1
""")

	write_versioned_function("mob/attack", f"""
scoreboard players operation #mob_part {ns}.data = @s {ns}.mob.part
execute store result score #can_see {ns}.data as @e[tag={ns}.target,limit=1] at @s run function {ns}:v{version}/mob/look
execute if score #can_see {ns}.data matches 0 run return run function {ns}:v{version}/mob/look_elsewhere

execute unless entity @s[tag={ns}.mob_engaged] run function {ns}:v{version}/mob/engage
execute if score #mob_attacked {ns}.data matches 1 run scoreboard players set @s {ns}.mob.reaction 0
execute if score @s {ns}.mob.reaction matches 1.. run return run scoreboard players remove @s {ns}.mob.reaction 1

# Read last: the equipment of a mob costs its whole NBT.
function {ns}:v{version}/mob/copy_gun_data
execute unless data storage {ns}:gun all.stats run return 0

# Level 5 mobs have perfect aim.
execute unless entity @s[tag={ns}.mob_lv5] at @s run function {ns}:v{version}/mob/apply_inaccuracy
execute at @s run function {ns}:v{version}/mob/fire_weapon
""")

	## Run as the target, at it: the mob looks at the torso, at the head above a cover or at the feet below one. One ray a tick.
	mob: str = f"@e[tag={ns}.ticking,limit=1]"
	write_versioned_function("mob/look", f"""
execute if score #mob_part {ns}.data matches 0 anchored eyes positioned ^ ^ ^ positioned ~ ~-0.5 ~ as {mob} run return run function {ns}:v{version}/mob/look_at
execute if score #mob_part {ns}.data matches 1 anchored eyes positioned ^ ^ ^ as {mob} run return run function {ns}:v{version}/mob/look_at
return run execute as {mob} run function {ns}:v{version}/mob/look_at
""")

	write_versioned_function("mob/look_elsewhere", f"""
scoreboard players add @s {ns}.mob.part 1
execute if score @s {ns}.mob.part matches ..2 run return 0

scoreboard players set @s {ns}.mob.part 0
tag @s remove {ns}.mob_engaged
""")

	## Run as the mob, at a point it turns to if it sees it.
	write_versioned_function("mob/look_at", f"""
execute store result score #can_see {ns}.data run function #bs.view:can_see_ata {{with:{{}}}}
execute if score #can_see {ns}.data matches 1 anchored eyes run rotate @s facing ~ ~ ~
return run scoreboard players get #can_see {ns}.data
""")

	write_versioned_function("mob/engage", f"""
tag @s add {ns}.mob_engaged
scoreboard players operation @s {ns}.mob.reaction = @s {ns}.mob.reaction_time
""")

	write_versioned_function("mob/init", f"""
tag @s add {ns}.mob_init

# 50 ticks unless set.
execute unless score @s {ns}.mob.active_time matches 1.. run scoreboard players set @s {ns}.mob.active_time 50

# 100 ticks unless set.
execute unless score @s {ns}.mob.sleep_time matches 0.. run scoreboard players set @s {ns}.mob.sleep_time 100

# 1 s.
scoreboard players set @s {ns}.cooldown 20

function {ns}:v{version}/mob/wake_up
""")

	write_versioned_function("mob/wake_up", f"""
tag @s remove {ns}.mob_sleeping
scoreboard players operation @s {ns}.mob.timer = @s {ns}.mob.active_time
""")

	write_versioned_function("mob/go_sleep", f"""
tag @s add {ns}.mob_sleeping
scoreboard players operation @s {ns}.mob.timer = @s {ns}.mob.sleep_time
""")

	write_versioned_function("mob/copy_gun_data", f"""
data remove storage {ns}:gun all
data modify storage {ns}:gun all set from entity @s equipment.mainhand.components."minecraft:custom_data".{ns}
""")

	## Not for level 5 mobs.
	write_versioned_function("mob/apply_inaccuracy", f"""
execute store result storage {ns}:temp _rot.max int 1 run scoreboard players get @s {ns}.mob.spread
function {ns}:v{version}/mob/apply_random_offset with storage {ns}:temp _rot
""")

	# The spread is in tenths of a degree.
	write_versioned_function("mob/apply_random_offset", f"""
$execute store result storage {ns}:temp _rot.yaw double 0.1 run random value -$(max)..$(max)
$execute store result storage {ns}:temp _rot.pitch double 0.1 run random value -$(max)..$(max)
function {ns}:v{version}/mob/apply_rotation_offset with storage {ns}:temp _rot
""")

	write_versioned_function("mob/apply_rotation_offset", """
$rotate @s ~$(yaw) ~$(pitch)
""")

	write_versioned_function("mob/fire_weapon", f"""
execute store result score @s {ns}.cooldown run data get storage {ns}:gun all.stats.{COOLDOWN}

# A launcher holds one round: it reloads after each shot.
execute store result score #mob_capacity {ns}.data run data get storage {ns}:gun all.stats.{CAPACITY}
execute if score #mob_capacity {ns}.data matches 1 if data storage {ns}:gun all.stats.{RELOAD_TIME} store result score @s {ns}.cooldown run data get storage {ns}:gun all.stats.{RELOAD_TIME}

scoreboard players set #bullets_to_fire {ns}.data 1
execute if data storage {ns}:gun all.stats.{PELLET_COUNT} store result score #bullets_to_fire {ns}.data run data get storage {ns}:gun all.stats.{PELLET_COUNT}

execute if data storage {ns}:gun all.stats.{GRENADE_TYPE} run return run function {ns}:v{version}/grenade/throw

# Weapons with projectile config fire slow projectiles instead of a raycast.
execute if data storage {ns}:gun all.stats.{PROJECTILE_SPEED} run return run function {ns}:v{version}/projectile/summon_loop

function {ns}:v{version}/mob/shoot

execute if data storage {ns}:gun all.sounds.fire run function {ns}:v{version}/mob/fire_sound with storage {ns}:gun all.sounds

# Weapon data in {ns}:signals.
data modify storage {ns}:signals on_shoot set value {{}}
data modify storage {ns}:signals on_shoot.weapon set from storage {ns}:gun all
function #{ns}:signals/on_shoot
""")

	write_versioned_function("mob/shoot", f"""
# Mobs use the base accuracy.
data modify storage {ns}:gun accuracy set from storage {ns}:gun all.stats.{ACCURACY_BASE}

tag @s add bs.raycast.omit
execute anchored eyes positioned ^ ^ ^ summon marker run function {ns}:v{version}/raycast/main
tag @s remove bs.raycast.omit

scoreboard players remove #bullets_to_fire {ns}.data 1
execute if score #bullets_to_fire {ns}.data matches 1.. run function {ns}:v{version}/mob/shoot
""")

	write_versioned_function("mob/fire_sound", f"""
$playsound {ns}:$(fire) player @a[distance=0.01..48] ~ ~ ~ 0.35 1 0.10
""")

	write_tick_file(f"""
execute if score #armed_mob_count {ns}.data matches 1.. as @e[tag={ns}.armed] at @s run function {ns}:v{version}/mob/tick

# Every 5 s: dying mobs never decrement the counter.
scoreboard players operation #armed_mob_phase {ns}.data = #total_tick {ns}.data
scoreboard players operation #armed_mob_phase {ns}.data %= #100 {ns}.data
execute if score #armed_mob_count {ns}.data matches 1.. if score #armed_mob_phase {ns}.data matches 0 store result score #armed_mob_count {ns}.data if entity @e[tag={ns}.armed]
""")

	## Everything but the gun, which Missions draws at random and zombie spawns may name. $(entity) is an id without namespace.
	reaction_lines: str = "\n".join(
		f"execute if score #mob_level {ns}.data matches {level} run scoreboard players set @s {ns}.mob.reaction_time {ticks}"
		for level, ticks in REACTION_TICKS.items()
	) + "\n" + "\n".join(
		f"execute if score #mob_level {ns}.data matches {level} run scoreboard players set @s {ns}.mob.spread {tenths}"
		for level, tenths in SPREAD_TENTHS.items()
	)
	write_versioned_function("mob/arm", f"""
tag @s add {ns}.armed
$scoreboard players set #mob_level {ns}.data $(level)
{reaction_lines}
$data modify entity @s CustomName set value [{{"text":"","color":"red"}},"Armed ",{{"translate":"entity.minecraft.$(entity)"}}," [Lv.$(level)]"]
data modify entity @s DeathLootTable set value "minecraft:empty"
data modify entity @s drop_chances set value {{mainhand:0.0f,offhand:0.0f,head:0.0f,chest:0.0f,legs:0.0f,feet:0.0f}}
data modify entity @s PersistenceRequired set value true
attribute @s minecraft:waypoint_transmit_range base set 32

$scoreboard players set @s {ns}.mob.active_time $(active_time)
$scoreboard players set @s {ns}.mob.sleep_time $(sleep_time)

scoreboard players add #armed_mob_count {ns}.data 1
""")
	write_versioned_function("mob/default/on_new", f"""
$function {ns}:v{version}/mob/arm {{entity:"$(entity)",level:$(level),active_time:$(active_time),sleep_time:$(sleep_time)}}
function {ns}:v{version}/utils/random_weapon
""")

	guns: list[str] = [weapon.item_id for weapon in (*PRIMARY_WEAPONS, *SECONDARY_WEAPONS) if weapon.in_loadout]
	# Missions keep the RPG-7: one death does not end a mission.
	write_weapon_draw("utils/random_weapon", guns)
	write_weapon_draw("utils/random_weapon_no_explosive", [
		gun for gun in guns if EXPLOSION_DAMAGE not in Item.from_id(gun).components["custom_data"][ns]["stats"]
	])
	# Level 5: perfect accuracy, always active.
	write_versioned_function("mob/default/on_new_lv5", f"""
$function {ns}:v{version}/mob/default/on_new {{entity:"$(entity)",level:5,active_time:72000,sleep_time:0}}
tag @s add {ns}.mob_lv5
""")

	# Unversioned entry points: maps store these function paths, and a versioned path breaks when the version changes
	# (a mission then spawns no enemy and completes at once).
	for level, active, sleep in [(1, 50, 100), (2, 50, 50), (3, 60, 20), (4, 72000, 1)]:
		write_function(
			f"{ns}:mob/default/level_{level}",
			f"""$execute summon $(entity) run function {ns}:v{version}/mob/default/on_new {{entity:"$(entity)",level:{level},active_time:{active},sleep_time:{sleep}}}"""
		)
	write_function(
		f"{ns}:mob/default/level_5",
		f"""$execute summon $(entity) run function {ns}:v{version}/mob/default/on_new_lv5 {{entity:"$(entity)"}}"""
	)


def write_weapon_draw(path: str, weapon_ids: list[str]) -> None:
	""" Write a function putting one of the weapons, each as likely, in the mainhand of @s. """
	ns: str = Mem.ctx.project_id
	picks: str = "\n".join(
		f"execute if score #random {ns}.data matches {index} run return run loot replace entity @s weapon.mainhand loot {ns}:i/{weapon_id}"
		for index, weapon_id in enumerate(weapon_ids, start=1)
	)
	write_versioned_function(path, f"""
execute store result score #random {ns}.data run random value 1..{len(weapon_ids)}
{picks}
""")

