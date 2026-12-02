
#> mgs:v5.4.4/zoom/spectator_clear
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/zoom/main
#

function mgs:v5.4.4/zoom/crosshair_clear
execute unless score @s mgs.zoom matches 1 unless score @s mgs.zoom_fx matches ..-1 unless score @s mgs.zoom_fx matches 1.. run return 0

# The scope and its fade-out are removed at once, with no ramp.
function mgs:v5.4.4/zoom/fx_clear
scoreboard players reset @s mgs.zoom
effect clear @s slowness

