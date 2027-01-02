
#> mgs:v5.10.0/multiplayer/gamemodes/dom/tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/game_tick
#

execute as @e[type=minecraft:marker,tag=mgs.dom_point] at @s run function mgs:v5.10.0/multiplayer/gamemodes/dom/point_tick

scoreboard players operation #dom_score_timer mgs.data -= #tick_delta mgs.data
execute if score #dom_score_timer mgs.data matches ..0 run function mgs:v5.10.0/multiplayer/gamemodes/dom/score_tick
execute if score #dom_score_timer mgs.data matches ..0 run scoreboard players set #dom_score_timer mgs.data 100

