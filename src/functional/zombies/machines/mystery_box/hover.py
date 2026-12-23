""" The hover actionbar for each box state. """
# Imports
from stewbeet import Mem, write_versioned_function

from .....config.stats.keys import BASE_WEAPON
from ....helpers.pictures import PICTURES
from ...common import ZombiesCommon


# Functions
def write_mystery_box_hover() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_versioned_function("zombies/mystery_box/hud_ready", """
data modify storage smithed.actionbar:input message set value {json:[{"text":"🎲 ","color":"white"},{"text":"Mystery Box","color":"light_purple"},{"text":" - ","color":"gray"},{"text":"Click to collect!","color":"green"}],priority:"conditional",freeze:5}
function #smithed.actionbar:message
""")

	# Ready with a known weapon: its picture and name, from hover_at_box.
	write_versioned_function("zombies/mystery_box/hud_ready_named", f"""
$data modify storage smithed.actionbar:input message set value {{json:["🎲  ",{{"text":"Pick up  ","color":"green"}},{PICTURES.component(f"$({BASE_WEAPON})")},"  ",{{"storage":"{ns}:temp","nbt":"_mb_hover_name","interpret":true,"color":"light_purple"}}],priority:"conditional",freeze:5}}
function #smithed.actionbar:message
""")

	write_versioned_function("zombies/mystery_box/hud_spinning", """
data modify storage smithed.actionbar:input message set value {json:["🎲 ",{"text":"Mystery Box","color":"light_purple"},{"text":" - ","color":"gray"},{"text":"Spinning...","color":"yellow"}],priority:"conditional",freeze:5}
function #smithed.actionbar:message
""")

	write_versioned_function("zombies/mystery_box/hud_price", ZombiesCommon.price_prompt(
		'"🎲 ",{"text":"Mystery Box","color":"light_purple"}', "#zb_mystery_box_price", objective="config"
	))

	write_versioned_function("zombies/mystery_box/hud_moving", """
data modify storage smithed.actionbar:input message set value {json:["🎲 ",{"text":"Mystery Box","color":"light_purple"},{"text":" - ","color":"gray"},{"text":"Moving...","color":"yellow"}],priority:"conditional",freeze:5}
function #smithed.actionbar:message
""")

	write_versioned_function("zombies/mystery_box/on_hover", f"""
# Only over a usable box (active, any box during a Fire Sale, a box with a pull in progress).
scoreboard players set #mb_usable {ns}.data 0
execute if entity @e[tag=bs.interaction.target,tag={ns}.mystery_box_active] run scoreboard players set #mb_usable {ns}.data 1
execute if score #zb_fire_sale_timer {ns}.data matches 1.. if entity @e[tag=bs.interaction.target,tag={ns}.mb_fs_active] run scoreboard players set #mb_usable {ns}.data 1
execute at @n[tag=bs.interaction.target] if entity @n[tag={ns}.mb_display,distance=..3] run scoreboard players set #mb_usable {ns}.data 1
execute if score #mb_usable {ns}.data matches 0 run return fail
execute unless data storage {ns}:zombies game{{state:"active"}} run return fail

execute if score #mb_move_timer {ns}.data matches 1.. if entity @e[tag=bs.interaction.target,tag={ns}.mystery_box_active] run return run function {ns}:v{version}/zombies/mystery_box/hud_moving

execute at @n[tag=bs.interaction.target] run function {ns}:v{version}/zombies/mystery_box/hover_at_box
""")

	## Run as the player, at the box.
	write_versioned_function("zombies/mystery_box/hover_at_box", f"""
scoreboard players operation @s {ns}.mb.hover = #total_tick {ns}.data
scoreboard players add @s {ns}.mb.hover 1

execute if entity @n[tag={ns}.mb_display,distance=..3,scores={{{ns}.mb.anim=1..}}] run return run function {ns}:v{version}/zombies/mystery_box/hud_spinning
# Ready: name the waiting weapon, else a generic prompt.
data remove storage {ns}:temp _mb_hover_name
execute if entity @n[tag={ns}.mb_display,distance=..3] run data modify storage {ns}:temp _mb_hover_name set from entity @n[tag={ns}.mb_display,distance=..3] item.components."minecraft:item_name"
data modify storage {ns}:temp _mb_hover set value {{{BASE_WEAPON}:""}}
data modify storage {ns}:temp _mb_hover.{BASE_WEAPON} set from entity @n[tag={ns}.mb_display,distance=..3] item.components."minecraft:custom_data".{ns}.stats.{BASE_WEAPON}
execute if entity @n[tag={ns}.mb_display,distance=..3] if data storage {ns}:temp _mb_hover_name run return run function {ns}:v{version}/zombies/mystery_box/hud_ready_named with storage {ns}:temp _mb_hover
execute if entity @n[tag={ns}.mb_display,distance=..3] run return run function {ns}:v{version}/zombies/mystery_box/hud_ready
function {ns}:v{version}/zombies/mystery_box/hud_price
""")

