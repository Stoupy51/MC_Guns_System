
#> mgs:v5.4.5/zoom/set
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/zoom/main
#

data modify storage mgs:gun all.stats.is_zoom set value true

data modify storage mgs:input with set value {"item_model":""}
data modify storage mgs:input with.item_model set from storage mgs:gun all.stats.models.zoom

function mgs:v5.4.5/utils/update_model with storage mgs:input with
function mgs:v5.4.5/ammo/modify_lore {slot:"weapon.mainhand"}
item modify entity @s weapon.mainhand mgs:v5.4.5/update_stats

playsound mgs:common/lean_in player @s
attribute @s minecraft:movement_speed modifier add mgs:aim -0.45 add_multiplied_total
scoreboard players set @s mgs.zoom 1

# Overlay level from the weapon's scope_level.
function mgs:v5.4.5/zoom/fx_enter

# Run as the player; weapon data in mgs:signals.
data modify storage mgs:signals on_zoom set value {}
data modify storage mgs:signals on_zoom.weapon set from storage mgs:gun all
function #mgs:signals/on_zoom

