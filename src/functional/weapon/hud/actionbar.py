""" Actionbar HUD: fire-mode indicator, ammo counter and the progress of a reload. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....config.stats.colors import END_HEX, START_HEX
from ....config.stats.keys import CAPACITY, DUAL_WIELD, FIRE_MODE, FIRE_MODES, REMAINING_BULLETS, SINGLE_RELOAD
from ...helpers.gauges import Gauge


# Functions
def main() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	write_versioned_function("actionbar/show", f"""
# Everything on the bar only changes while the weapon is in use, so idle refreshes every 10 ticks instead of every tick
# (~50 commands and a macro parse); ab_force (fire-mode toggle) forces a refresh the use detection cannot see.
scoreboard players set #ab_active {ns}.data 0
execute if score @s {ns}.cooldown > #total_tick {ns}.data run scoreboard players set #ab_active {ns}.data 1
execute if score @s {ns}.pending_clicks matches 0.. run scoreboard players set #ab_active {ns}.data 1
execute if score @s {ns}.previous_dps matches 1.. run scoreboard players set #ab_active {ns}.data 1
execute if score @s {ns}.ab_force matches 1 run scoreboard players set #ab_active {ns}.data 1
scoreboard players operation #ab_phase {ns}.data = #total_tick {ns}.data
scoreboard players operation #ab_phase {ns}.data %= #10 {ns}.data
execute if score #ab_active {ns}.data matches 0 unless score #ab_phase {ns}.data matches 0 run return 0
scoreboard players set @s {ns}.ab_force 0

function {ns}:v{version}/actionbar/build_fire_mode_indicator

function {ns}:v{version}/actionbar/add_cooldown_indicator

data modify storage {ns}:temp actionbar.list append value " "

# Shells loaded one by one already show how far their reload is.
scoreboard players set #ab_reload {ns}.data 0
execute if entity @s[tag={ns}.reloading] unless data storage {ns}:gun all.stats.{SINGLE_RELOAD} run scoreboard players set #ab_reload {ns}.data 1
execute if score #ab_reload {ns}.data matches 1 run function {ns}:v{version}/actionbar/add_reload
execute if score #ab_reload {ns}.data matches 0 if data storage {ns}:gun all.stats.{DUAL_WIELD} run function {ns}:v{version}/actionbar/add_left_magazine
execute if score #ab_reload {ns}.data matches 0 run function {ns}:v{version}/actionbar/add_magazine
function {ns}:v{version}/actionbar/add_reserve

function {ns}:v{version}/actionbar/add_dps

# One bar holds one message: a bomb carrier reads the reminder after the gun, instead of a second message hiding the gun.
execute if entity @s[tag={ns}.snd_carrier] run data modify storage {ns}:temp actionbar.list append value {{"text":"    💣 You have the bomb: plant at a site","color":"gold"}}
execute if entity @s[tag={ns}.demo_atk] run data modify storage {ns}:temp actionbar.list append value {{"text":"    💣 You are carrying a bomb - sneak at a site to plant","color":"gold"}}

function {ns}:v{version}/actionbar/display with storage {ns}:temp actionbar
""")

	# [P | S | B | A], each letter only when the weapon has that mode; a throwable without a list shows its current mode.
	mode_lines: str = "\n\n".join(f"""execute store result score #has_mode {ns}.data if data storage {ns}:gun all.stats.{FIRE_MODES}[{{name:"{mode}"}}]
execute if data storage {ns}:gun all.stats{{{FIRE_MODE}:"{mode}"}} run scoreboard players set #has_mode {ns}.data 1
execute if score #has_mode {ns}.data matches 1 if score #ab_modes {ns}.data matches 1.. run data modify storage {ns}:temp actionbar.list append value {{"text":" | "}}
execute if score #has_mode {ns}.data matches 1 if data storage {ns}:gun all.stats{{{FIRE_MODE}:"{mode}"}} run data modify storage {ns}:temp actionbar.list append value {{"text":"{letter}","color":"yellow","bold":true}}
execute if score #has_mode {ns}.data matches 1 unless data storage {ns}:gun all.stats{{{FIRE_MODE}:"{mode}"}} run data modify storage {ns}:temp actionbar.list append value {{"text":"{letter}"}}
execute if score #has_mode {ns}.data matches 1 run scoreboard players add #ab_modes {ns}.data 1""" for letter, mode in (("P", "pump"), ("S", "semi"), ("B", "burst"), ("A", "auto")))
	write_versioned_function("actionbar/build_fire_mode_indicator", f"""
data modify storage {ns}:temp actionbar set value {{list:[]}}

data modify storage {ns}:temp actionbar.list append value {{"text":"","color":"#{START_HEX}"}}
data modify storage {ns}:temp actionbar.list append value {{"text":"[ ","color":"#{END_HEX}"}}
scoreboard players set #ab_modes {ns}.data 0

{mode_lines}

data modify storage {ns}:temp actionbar.list append value {{"text":" ] ","color":"#{END_HEX}"}}
""")

	# On the left of the other one. Its reserve only shows when it has magazines of its own.
	write_versioned_function("actionbar/add_left_magazine", f"""
function {ns}:v{version}/dual_wield/take_left
function {ns}:v{version}/actionbar/add_magazine
execute if score @s {ns}.reserve_ammo matches 0.. run function {ns}:v{version}/actionbar/add_reserve
function {ns}:v{version}/dual_wield/take_right
data modify storage {ns}:temp actionbar.list append value "    "
""")

	# Above 15 bullets, numbers; otherwise icons.
	write_versioned_function("actionbar/add_magazine", f"""
execute store result score #capacity {ns}.data run data get storage {ns}:gun all.stats.{CAPACITY}
scoreboard players operation #remaining {ns}.data = @s {ns}.{REMAINING_BULLETS}
execute if score #capacity {ns}.data matches 16.. run return run function {ns}:v{version}/actionbar/add_numeric_ammo
function {ns}:v{version}/actionbar/add_icon_ammo
""")

	# Written as text: a score would show its last value for both guns of a dual wield.
	write_versioned_function("actionbar/add_numeric_ammo", f"""
execute store result storage {ns}:temp actionbar.count int 1 run scoreboard players get #remaining {ns}.data
data modify storage {ns}:temp actionbar.list append string storage {ns}:temp actionbar.count
data modify storage {ns}:temp actionbar.list append value {{"text":"x "}}
data modify storage {ns}:temp actionbar.list append value {{"text":"A","font":"{ns}:icons","shadow_color":[0,0,0,0],"color":"white"}}
""")

	write_versioned_function("actionbar/add_reserve", f"""
data modify storage {ns}:temp actionbar.list append value {{"text":" | ","color":"#{END_HEX}"}}
execute store result storage {ns}:temp actionbar.count int 1 run scoreboard players get @s {ns}.reserve_ammo
data modify storage {ns}:temp actionbar.list append string storage {ns}:temp actionbar.count
data modify storage {ns}:temp actionbar.list append value {{"text":"x "}}
data modify storage {ns}:temp actionbar.list append value {{"text":"A","font":"{ns}:icons","shadow_color":[0,0,0,0],"color":"gray"}}
""")

	write_versioned_function("actionbar/add_icon_ammo", f"""
scoreboard players set #i {ns}.data 0
execute if score #i {ns}.data < #capacity {ns}.data run function {ns}:v{version}/actionbar/build_icon_loop
""")

	write_versioned_function("actionbar/build_icon_loop", f"""
# Full by default.
data modify storage {ns}:temp actionbar.list append value {{"text":"A","font":"{ns}:icons","shadow_color":[0,0,0,0]}}

# Empty bullets are outlines.
execute if score #i {ns}.data >= #remaining {ns}.data run data modify storage {ns}:temp actionbar.list[-1] set value {{"text":"B","font":"{ns}:icons","color":"gray","shadow_color":[0,0,0,0]}}

scoreboard players add #i {ns}.data 1

execute if score #i {ns}.data < #capacity {ns}.data run function {ns}:v{version}/actionbar/build_icon_loop
""")

	# This tick counts as done, so the gauge is full on the last one.
	write_versioned_function("actionbar/add_reload", f"""
scoreboard players operation #ab_total {ns}.data = @s {ns}.reload_ticks
scoreboard players operation #ab_done {ns}.data = #ab_total {ns}.data
scoreboard players operation #ab_done {ns}.data += #total_tick {ns}.data
scoreboard players operation #ab_done {ns}.data -= @s {ns}.cooldown
scoreboard players add #ab_done {ns}.data 1
{Gauge.fill("#ab_done", "#ab_total")}
data modify storage {ns}:temp actionbar.list append value {Gauge.component(f"#{END_HEX}")}
""")

	# Green ● when ready to fire, dark red ● on cooldown.
	write_versioned_function("actionbar/add_cooldown_indicator", f"""
execute if score @s {ns}.cooldown <= #total_tick {ns}.data run data modify storage {ns}:temp actionbar.list append value {{"text":" ● ","color":"green"}}
execute if score @s {ns}.cooldown > #total_tick {ns}.data run data modify storage {ns}:temp actionbar.list append value {{"text":" ● ","color":"dark_red"}}
""")

	# Through Smithed Actionbar, with persistent priority.
	write_versioned_function("actionbar/display", """
$data modify storage smithed.actionbar:input message set value {json:$(list),priority:'persistent',freeze:1}
function #smithed.actionbar:message
""")

	# Run on the last tick of a message about what the player looks at or does, such as a price: they turned away.
	# The gun takes the bar back, and without one the bar is cleared, as the game leaves a message there for 3 seconds.
	write_versioned_function("actionbar/free", f"""
scoreboard players set @s {ns}.ab_force 1
execute unless data storage {ns}:gun all.gun run title @s actionbar ""
""")

	# previous_dps: damage x10 per second, snapshotted every 20 ticks.
	write_versioned_function("actionbar/add_dps", f"""
execute store result score #dps_raw {ns}.data run scoreboard players get @s {ns}.previous_dps
execute if entity @s[tag={ns}.practice] unless score @s {ns}.range_m matches 1.. run return 0
execute if entity @s[tag={ns}.practice] run scoreboard players operation #dps_raw {ns}.data = @s {ns}.range_dmg

scoreboard players operation #dps_int {ns}.data = #dps_raw {ns}.data
scoreboard players operation #dps_int {ns}.data /= #10 {ns}.data
scoreboard players operation #dps_dec {ns}.data = #dps_raw {ns}.data
scoreboard players operation #dps_dec {ns}.data %= #10 {ns}.data

data modify storage {ns}:temp actionbar.list append value "    "
data modify storage {ns}:temp actionbar.list append value {{"text":"⚡","color":"#{END_HEX}"}}
data modify storage {ns}:temp actionbar.list append value " "
data modify storage {ns}:temp actionbar.list append value {{"score":{{"name":"#dps_int","objective":"{ns}.data"}}}}
data modify storage {ns}:temp actionbar.list append value {{"text":"."}}
data modify storage {ns}:temp actionbar.list append value {{"score":{{"name":"#dps_dec","objective":"{ns}.data"}}}}
data modify storage {ns}:temp actionbar.list append value " "
execute unless entity @s[tag={ns}.practice] run return run data modify storage {ns}:temp actionbar.list append value {{"text":"dps","color":"#{END_HEX}"}}
data modify storage {ns}:temp actionbar.list append value {{"text":"HP   /   ","color":"gold"}}
data modify storage {ns}:temp actionbar.list append value {{"score":{{"name":"@s","objective":"{ns}.range_m"}}}}
data modify storage {ns}:temp actionbar.list append value {{"text":" m","color":"aqua"}}
""")

