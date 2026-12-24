""" Aim-down-sights state, and the edges that drive the scope and crosshair post effects. """
# Imports
from stewbeet import Mem, write_versioned_function

from ....config.stats.keys import DUAL_WIELD, IS_ZOOM, MODELS

# Constants
AIM_SLOWDOWN: float = 0.45
""" Share of their speed an aiming player loses, which also narrows their view. """


# Functions
def main() -> None:
	ns: str = Mem.ctx.project_id
	version: str = Mem.ctx.project_version

	# A modifier of its own, not a slowness effect: another pack's would be lost with it.
	full_speed: str = f"attribute @s minecraft:movement_speed modifier remove {ns}:aim"

	write_versioned_function("zoom/main", f"""
# Spectators see no crosshair and no scope: a death while aiming leaves both applied.
execute if entity @s[gamemode=spectator] run return run function {ns}:v{version}/zoom/spectator_clear

# No gun.
execute unless data storage {ns}:gun all.gun run return run function {ns}:v{version}/zoom/check_slowness

# Grenades cannot aim, but still get the movement crosshair.
execute if data storage {ns}:gun all.stats.grenade_type run return run function {ns}:v{version}/zoom/crosshair_spread

# No zoom with a gun in each hand, while reloading, nor while the weapon is still being raised: the scope lens would show before the model reaches the centre.
scoreboard players set #is_sneaking {ns}.data 0
execute if predicate {ns}:v{version}/is_sneaking unless data storage {ns}:gun all.stats.{DUAL_WIELD} unless entity @s[tag={ns}.reloading] unless score @s {ns}.zoom_ready > #total_tick {ns}.data run scoreboard players set #is_sneaking {ns}.data 1

execute if data storage {ns}:gun all.stats.{IS_ZOOM} if score #is_sneaking {ns}.data matches 0 run return run function {ns}:v{version}/zoom/remove

# Keyed on the score, not the item: a gun switched away from mid-aim keeps its zoom stat.
execute if score #is_sneaking {ns}.data matches 1 unless score @s {ns}.zoom matches 1 run return run function {ns}:v{version}/zoom/set

## The scope overlay while aiming, the spread crosshair otherwise; the crosshair is hidden behind the scope.
execute if score @s {ns}.zoom matches 1 run return run function {ns}:v{version}/zoom/crosshair_clear
function {ns}:v{version}/zoom/crosshair_spread
""")

	write_versioned_function("zoom/spectator_clear", f"""
function {ns}:v{version}/zoom/crosshair_clear
execute unless score @s {ns}.zoom matches 1 unless score @s {ns}.zoom_fx matches ..-1 unless score @s {ns}.zoom_fx matches 1.. run return 0

# The scope and its fade-out are removed at once, with no ramp.
function {ns}:v{version}/zoom/fx_clear
scoreboard players reset @s {ns}.zoom
{full_speed}
""")

	write_versioned_function("zoom/remove", f"""
data remove storage {ns}:gun all.stats.{IS_ZOOM}

data modify storage {ns}:input with set value {{"item_model":""}}
data modify storage {ns}:input with.item_model set from storage {ns}:gun all.stats.{MODELS}.normal

function {ns}:v{version}/utils/update_model with storage {ns}:input with
function {ns}:v{version}/ammo/modify_lore {{slot:"weapon.mainhand"}}
item modify entity @s weapon.mainhand {ns}:v{version}/update_stats

playsound {ns}:common/lean_out player
scoreboard players reset @s {ns}.zoom
{full_speed}

# The scope overlay switches to its fade-out id.
function {ns}:v{version}/zoom/fx_leave

# Run as the player; weapon data in mgs:signals.
data modify storage {ns}:signals on_unzoom set value {{}}
data modify storage {ns}:signals on_unzoom.weapon set from storage {ns}:gun all
function #{ns}:signals/on_unzoom
""")

	write_versioned_function("zoom/set", f"""
data modify storage {ns}:gun all.stats.{IS_ZOOM} set value true

data modify storage {ns}:input with set value {{"item_model":""}}
data modify storage {ns}:input with.item_model set from storage {ns}:gun all.stats.{MODELS}.zoom

function {ns}:v{version}/utils/update_model with storage {ns}:input with
function {ns}:v{version}/ammo/modify_lore {{slot:"weapon.mainhand"}}
item modify entity @s weapon.mainhand {ns}:v{version}/update_stats

playsound {ns}:common/lean_in player @s
attribute @s minecraft:movement_speed modifier add {ns}:aim -{AIM_SLOWDOWN} add_multiplied_total
scoreboard players set @s {ns}.zoom 1

# Overlay level from the weapon's scope_level.
function {ns}:v{version}/zoom/fx_enter

# Run as the player; weapon data in mgs:signals.
data modify storage {ns}:signals on_zoom set value {{}}
data modify storage {ns}:signals on_zoom.weapon set from storage {ns}:gun all
function #{ns}:signals/on_zoom
""")

	# Clears the player-side zoom on weapon switch without touching the held item: mgs:gun already holds the new weapon, so zoom/remove would corrupt it.
	# The old item keeps its zoomed stats until zoom/main sees it held again.
	write_versioned_function("zoom/clear_state", f"""
playsound {ns}:common/lean_out player @s
scoreboard players reset @s {ns}.zoom
{full_speed}
function {ns}:v{version}/zoom/fx_leave
""")

	write_versioned_function("zoom/check_slowness", f"""
# No gun: the vanilla crosshair sprite is blank, so the shader draws a copy of it.
function {ns}:v{version}/zoom/crosshair_base

# Switched away from a gun while zoomed: remove the slowness.
execute unless score @s {ns}.zoom matches 1 run return fail
playsound {ns}:common/lean_out player @s
scoreboard players reset @s {ns}.zoom
{full_speed}
function {ns}:v{version}/zoom/fx_leave
""")

