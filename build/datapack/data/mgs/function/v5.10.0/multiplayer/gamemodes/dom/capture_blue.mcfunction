
#> mgs:v5.10.0/multiplayer/gamemodes/dom/capture_blue
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/dom/point_tick
#

scoreboard players remove @s mgs.mp.dom_progress 2
execute if score @s mgs.mp.dom_progress matches ..-101 run scoreboard players set @s mgs.mp.dom_progress -100

# Halfway, the other team loses the point.
execute if score @s mgs.mp.dom_owner matches 1 if score @s mgs.mp.dom_progress matches ..0 run function mgs:v5.10.0/multiplayer/gamemodes/dom/neutralize_blue
execute if score @s mgs.mp.dom_progress matches -100 unless score @s mgs.mp.dom_owner matches 2 run function mgs:v5.10.0/multiplayer/gamemodes/dom/take_blue

function mgs:v5.10.0/multiplayer/gamemodes/dom/show_progress

