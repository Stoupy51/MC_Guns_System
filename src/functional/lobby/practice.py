
# Imports
import json

from stewbeet import Mem, write_function, write_load_file, write_versioned_function

from ...config.catalogs import PRIMARY_WEAPONS, SECONDARY_WEAPONS, TRIG_PRACTICE
from ...config.stats.keys import DAMAGE
from ..helpers.dialogs import Dialogs
from .queues import queues

# Constants
TARGET_ROWS: dict[int, tuple[int, float, tuple[int, ...]]] = {
	5: (0, 72.25, (-15, -9, -3, 3, 9, 15)),
	10: (0, 71.5, (-12, -6, 0, 6, 12)),
	18: (2, 73.35, (-16, -5, 5, 16)),
	30: (4, 76.15, (-16, -8, 0, 8, 16)),
	45: (8, 80.5, (-16, -5, 5, 16)),
	60: (12, 86.25, (-15, -9, -3, 3, 9, 15)),
}
""" Depth from the yellow line, rise, label Y and horizontal offsets from the middle of the range, in blocks. """


# Functions
def write_practice() -> None:
	ns: str = Mem.ctx.project_id
	root: str = f"{ns}:v{Mem.ctx.project_version}"
	path: str = f"{root}/lobby/practice"
	write_load_file(f"""
scoreboard objectives add {ns}.range_dmg dummy
scoreboard objectives add {ns}.range_m dummy
""")
	guns = [*PRIMARY_WEAPONS, *SECONDARY_WEAPONS]
	actions = [
		Dialogs.dialog_run_btn(gun.display_name, f"/trigger {ns}.player.config set {index}", "Try this weapon in slot 1", "aqua")
		for index, gun in enumerate(guns, TRIG_PRACTICE + 1)
	]
	dialog = {
		"type": "minecraft:multi_action", "title": {"text": "Firing range", "color": "gold"},
		"body": [{"type": "minecraft:plain_message", "contents": "Select a gun for slot 1. Pick again to refill. Shoot from the yellow line"}],
		"columns": 3, "actions": actions, "pause": False, "exit_action": Dialogs.close_action({"translate": "gui.done"}),
		"after_action": "none",
	}

	idle = " ".join(f"unless score @s {queue.in_game} matches 1.." for queue in queues())
	inside = f"if dimension {ns}:multiplayer if entity @s[x=-56,y=69,z=-3,dx=38,dy=3,dz=5,gamemode=!spectator] {idle}"
	loan = "*[custom_data~{mgs_loan:true}]"
	write_versioned_function("lobby/practice/select", f"""
execute {inside} if block -34 68 7 minecraft:target run return run function {path}/borrow
""")
	borrow = f"""
execute if score @s {ns}.player.config matches {TRIG_PRACTICE} run return run function {path}/menu
execute if items entity @s hotbar.0 * unless items entity @s hotbar.0 {loan} run return run tellraw @s {{text:"Free slot 1 to try a gun",color:"yellow"}}
clear @s {loan}
"""
	for index, gun in enumerate(guns, TRIG_PRACTICE + 1):
		borrow += f"""
execute if score @s {ns}.player.config matches {index} run loot replace entity @s hotbar.0 loot {ns}:i/{gun.item_id}
"""
	write_versioned_function("lobby/practice/borrow", borrow + f"""
execute unless items entity @s hotbar.0 * run return fail
item modify entity @s hotbar.0 {{type:"minecraft:set_custom_data",tag:{{mgs_loan:true}}}}
scoreboard players reset @s {ns}.range_m
tag @s add {ns}.practice
""")
	write_versioned_function("lobby/practice/menu", f"""
scoreboard players set #dialog_shown {ns}.data 1
dialog show @s {json.dumps(dialog, ensure_ascii=False)}
""")
	write_versioned_function("player/tick", f"""
execute if entity @s[tag={ns}.practice] run function {path}/check
execute unless entity @s[tag={ns}.practice] if items entity @s weapon.mainhand {loan} run clear @s {loan}
""", prepend=True)
	write_versioned_function("lobby/practice/check", f"""
execute {inside} if block -34 68 7 minecraft:target run return 1
clear @s {loan}
tag @s remove {ns}.practice
""")
	write_impacts(ns, root, path)
	write_targets(ns, path)


def write_impacts(ns: str, root: str, path: str) -> None:
	write_versioned_function("lobby/practice/hit", f"""
scoreboard players operation #range_sum {ns}.data += #damage {ns}.data
execute as @p[tag={ns}.ticking,tag={ns}.practice] run function {path}/feedback
""")
	write_versioned_function("lobby/practice/feedback", f"""
scoreboard players operation @s {ns}.range_dmg = #range_sum {ns}.data
scoreboard players operation @s {ns}.range_m = #raycast_distance {ns}.data
scoreboard players add @s {ns}.range_m 50
scoreboard players operation @s {ns}.range_m /= #100 {ns}.data
scoreboard players set @s {ns}.ab_force 1
particle minecraft:crit ~ ~1 ~ 0.22 0.5 0.22 0.1 15 force @s
execute at @s run playsound minecraft:block.note_block.pling player @s ~ ~ ~ 0.6 1.5
""")
	write_versioned_function("lobby/practice/blast", f"""
particle minecraft:explosion ~ ~ ~ 0 0 0 0 1 force @a[tag={ns}.practice,distance=..80]
execute if entity @n[type=minecraft:mannequin,tag={ns}.dummy,distance=..2] run function {path}/direct
function {root}/projectile/delete
""")
	# Centimetres keep the squared distance inside a scoreboard integer across the entire range.
	axes = "\n".join(f"""
execute store result score #delta {ns}.data run data get entity @s Pos[{axis}] 100
execute store result score #start {ns}.data run data get entity @s data.origin[{axis}] 100
scoreboard players operation #delta {ns}.data -= #start {ns}.data
scoreboard players operation #delta {ns}.data *= #delta {ns}.data
scoreboard players operation $math.isqrt.x bs.in += #delta {ns}.data""" for axis in range(3))
	write_versioned_function("lobby/practice/direct", f"""
scoreboard players set $math.isqrt.x bs.in 0
{axes}
function #bs.math:isqrt
scoreboard players operation #raycast_distance {ns}.data = $math.isqrt bs.out
# The muzzle starts 69 cm ahead of the shooter's eyes.
scoreboard players add #raycast_distance {ns}.data 69
execute store result score #range_sum {ns}.data run data get entity @s data.config.{DAMAGE} 10
function {root}/projectile/tag_shooter
execute at @n[type=minecraft:mannequin,tag={ns}.dummy,distance=..2] as @p[tag={ns}.temp_shooter,tag={ns}.practice] run function {path}/feedback
tag @a[tag={ns}.temp_shooter] remove {ns}.temp_shooter
""")


def write_targets(ns: str, path: str) -> None:
	""" A repeat command block under the stand keeps the same targets until everyone leaves. """
	dummies = f"@e[type=minecraft:mannequin,tag={ns}.dummy,distance=..72]"
	write_function(f"{ns}:practice/targets", f"""
scoreboard players operation #range_tick {ns}.data = #total_tick {ns}.data
scoreboard players operation #range_tick {ns}.data %= #20 {ns}.data
execute unless score #range_tick {ns}.data matches 0 run return 0
execute unless entity @a[x=-57,y=68,z=-4,dx=40,dy=6,dz=7] run return run kill @e[tag={ns}.range,distance=..72]
execute unless entity {dummies} run function {path}/spawn
""")
	lanes = "\n".join(
		f"execute positioned {x - 36.5} {69 + rise} {depth + 2.5} summon minecraft:mannequin run function {path}/dummy"
		for depth, (rise, _, offsets) in TARGET_ROWS.items() for x in offsets
	)
	labels: list[str] = []
	# Stagger the signs vertically so the far rows stay legible from the two outer booths.
	for depth, (_, height, _) in TARGET_ROWS.items():
		scale = max(1.5, depth / 12)
		for side in (-1, 1):
			x = -36.5 + side * min(13, depth + 1)
			labels.append(
				f'summon text_display {x} {height} {depth + 2.5} {{Tags:["{ns}.range"],billboard:"fixed",Rotation:[180f,0f],'
				f'text:{{text:" {depth} m ",color:"yellow",bold:true}},background:-268435456,shadow:true,view_range:2f,'
				f'transformation:[{scale}f,0f,0f,0f,0f,{scale}f,0f,0f,0f,0f,{scale}f,0f,0f,0f,0f,1f]}}'
			)
	write_versioned_function("lobby/practice/spawn", f"""
execute store result score #registered {ns}.data run data get storage {ns}:stats known
execute unless score #registered {ns}.data matches 1.. run return 0
execute store result score #skin {ns}.data run random value 0..2147483646
{lanes}
{"\n".join(labels)}
""")
	write_versioned_function("lobby/practice/dummy", f"""
scoreboard players operation #skin {ns}.data %= #registered {ns}.data
execute store result storage {ns}:temp range.index int 1 run scoreboard players get #skin {ns}.data
scoreboard players add #skin {ns}.data 1
data merge entity @s {{hide_description:true,immovable:true,Silent:true,NoGravity:true,Invulnerable:true,Rotation:[180f,0f],Tags:["{ns}.dummy","{ns}.range"]}}
function {path}/skin with storage {ns}:temp range
""")
	write_versioned_function("lobby/practice/skin", f"""
$data modify storage {ns}:temp range.profile.id set from storage {ns}:stats known[$(index)]
data modify entity @s profile set from storage {ns}:temp range.profile
""")

