
#> mgs:v5.10.0/zoom/spectator_clear
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zoom/main
#

function mgs:v5.10.0/zoom/crosshair_clear
execute unless score @s mgs.zoom matches 1 unless score @s mgs.zoom_fx matches ..-1 unless score @s mgs.zoom_fx matches 1.. run return 0

# The scope and its fade-out are removed at once, with no ramp.
function mgs:v5.10.0/zoom/fx_clear
scoreboard players reset @s mgs.zoom
attribute @s minecraft:movement_speed modifier remove mgs:aim

