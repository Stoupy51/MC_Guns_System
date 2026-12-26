""" Collecting the rolled perk, hover feedback and the game hooks. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....core.feedback import ZombiesFeedback
from ...common import NEEDS_POWER, ZombiesCommon
from ..perks.definitions import PERK_DEFINITIONS
from .shared import PERK_IDS


# Functions
def write_wunderfizz_collect() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	## Run as an orb left uncollected for 10 s: no refund, the spin happened.
	write_versioned_function("zombies/wunderfizz/orb_expire", """
particle minecraft:smoke ~ ~ ~ 0.2 0.2 0.2 0.02 10 force @a[distance=..48]
kill @s
""")

	## Run as the player, at the machine.
	collect_dispatch: str = "\n".join(
		f'execute if score #wf_pick {ns}.data matches {i} run data modify storage {ns}:temp _wf_grant.perk_id set value "{pid}"'
		for i, pid in enumerate(PERK_IDS)
	)
	write_versioned_function("zombies/wunderfizz/collect", f"""
scoreboard players operation #wf_pick {ns}.data = @n[type=item_display,tag={ns}.wunderfizz_orb,distance=..3] {ns}.zb.wf.perk
data remove storage {ns}:temp _wf_grant.perk_id
{collect_dispatch}
execute if data storage {ns}:temp _wf_grant.perk_id run function {ns}:v{version}/zombies/perks/apply with storage {ns}:temp _wf_grant
kill @n[type=item_display,tag={ns}.wunderfizz_orb,distance=..3]
{ZombiesFeedback.zb_sound('success')}
""")

	name: str = '"🎰 ",{"text":"Der Wunderfizz","color":"gold"}'
	write_versioned_function("zombies/wunderfizz/on_hover", f"""
# The player's ready perk: prompt the pick-up instead of the cost.
execute at @n[tag=bs.interaction.target] if entity @n[type=item_display,tag={ns}.wunderfizz_orb,distance=..3,scores={{{ns}.zb.wf.anim=..0}}] if score @s {ns}.zb.wf_pid = @n[type=item_display,tag={ns}.wunderfizz_orb,distance=..3] {ns}.zb.wf.buyer run return run function {ns}:v{version}/zombies/wunderfizz/hover_result

execute if score @n[tag=bs.interaction.target] {ns}.zb.wf.power matches 1 unless score #zb_power {ns}.data matches 1 run return run function {ns}:v{version}/zombies/wunderfizz/show_no_power
execute store result score #wf_price {ns}.data run scoreboard players get @n[tag=bs.interaction.target] {ns}.zb.wf.price
{ZombiesCommon.price_prompt(name, "#wf_price", '{"text":"   Random perk","color":"gray"}')}
""")
	write_versioned_function("zombies/wunderfizz/show_no_power", ZombiesCommon.closed_prompt(name, NEEDS_POWER))

	## Run as the player, at the machine.
	hover_result_dispatch: str = "\n".join(
		f'execute if score #wf_pick {ns}.data matches {i} run data modify storage smithed.actionbar:input message set value {{json:[{{"text":"🎰 ","color":"white"}},{{"text":"Pick up ","color":"green"}},{{"text":"{PERK_DEFINITIONS[pid].display_name}","color":"{PERK_DEFINITIONS[pid].text_color}","bold":true}}],priority:"conditional",freeze:5}}'
		for i, pid in enumerate(PERK_IDS)
	)
	write_versioned_function("zombies/wunderfizz/hover_result", f"""
scoreboard players operation #wf_pick {ns}.data = @n[type=item_display,tag={ns}.wunderfizz_orb,distance=..3] {ns}.zb.wf.perk
{hover_result_dispatch}
function #smithed.actionbar:message
""")

	write_versioned_function("zombies/preload_complete", f"""
execute if data storage {ns}:zombies game.map.wunderfizz[0] run function {ns}:v{version}/zombies/wunderfizz/setup
""")

	write_versioned_function("zombies/power/turn_on", f"""
function {ns}:v{version}/zombies/wunderfizz/sync_displays
""")

	write_versioned_function("zombies/game_tick", f"""
execute as @e[type=item_display,tag={ns}.wunderfizz_orb] at @s run function {ns}:v{version}/zombies/wunderfizz/orb_tick
execute if score #wf_move_timer {ns}.data matches 1.. run function {ns}:v{version}/zombies/wunderfizz/move_tick
""")

	write_versioned_function("zombies/start", f"""
kill @e[type=item_display,tag={ns}.wunderfizz_orb]
kill @e[tag={ns}.wf_display]
kill @e[tag={ns}.wf_bear]
scoreboard players set #wf_uses {ns}.data 0
scoreboard players set #wf_move_timer {ns}.data 0
""")
	write_versioned_function("zombies/stop", f"""
kill @e[type=item_display,tag={ns}.wunderfizz_orb]
kill @e[tag={ns}.wf_display]
kill @e[tag={ns}.wf_bear]
scoreboard players set #wf_uses {ns}.data 0
scoreboard players set #wf_move_timer {ns}.data 0
""")

