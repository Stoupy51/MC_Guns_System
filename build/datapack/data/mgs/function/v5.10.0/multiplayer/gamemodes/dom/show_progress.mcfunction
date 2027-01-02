
#> mgs:v5.10.0/multiplayer/gamemodes/dom/show_progress
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/dom/capture_red
#			mgs:v5.10.0/multiplayer/gamemodes/dom/capture_blue
#

data modify storage mgs:temp _dom_disc.color set value "FF3B3B"
execute if score @s mgs.mp.dom_progress matches ..-1 run data modify storage mgs:temp _dom_disc.color set value "4A7DFF"
execute store result storage mgs:temp _dom_disc.scale float 0.015625 run scoreboard players get @s mgs.mp.dom_progress
function mgs:v5.10.0/multiplayer/gamemodes/dom/set_disc with storage mgs:temp _dom_disc

