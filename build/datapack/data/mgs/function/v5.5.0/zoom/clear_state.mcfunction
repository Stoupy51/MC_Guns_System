
#> mgs:v5.5.0/zoom/clear_state
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/switch/on_weapon_switch
#

playsound mgs:common/lean_out player @s
scoreboard players reset @s mgs.zoom
attribute @s minecraft:movement_speed modifier remove mgs:aim
function mgs:v5.5.0/zoom/fx_leave

