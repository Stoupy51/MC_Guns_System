
#> mgs:v5.4.5/zoom/clear_state
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/switch/on_weapon_switch
#

playsound mgs:common/lean_out player @s
scoreboard players reset @s mgs.zoom
attribute @s minecraft:movement_speed modifier remove mgs:aim
function mgs:v5.4.5/zoom/fx_leave

