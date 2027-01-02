
#> mgs:v5.10.0/multiplayer/gamemodes/dom/point_tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/dom/tick [ at @s ]
#

execute store result score #dom_red mgs.data if entity @a[distance=..5,gamemode=!spectator,scores={mgs.mp.in_game=1,mgs.mp.team=1}]
execute store result score #dom_blue mgs.data if entity @a[distance=..5,gamemode=!spectator,scores={mgs.mp.in_game=1,mgs.mp.team=2}]

# A team alone on the point pulls the progress to its end.
execute if score #dom_red mgs.data matches 1.. if score #dom_blue mgs.data matches 0 unless score @s mgs.mp.dom_progress matches 100 run function mgs:v5.10.0/multiplayer/gamemodes/dom/capture_red
execute if score #dom_blue mgs.data matches 1.. if score #dom_red mgs.data matches 0 unless score @s mgs.mp.dom_progress matches -100 run function mgs:v5.10.0/multiplayer/gamemodes/dom/capture_blue

scoreboard players operation #zone_holder mgs.data = @s mgs.mp.dom_owner
execute if score #dom_red mgs.data matches 1.. if score #dom_blue mgs.data matches 1.. run scoreboard players set #zone_holder mgs.data 3
function mgs:v5.10.0/multiplayer/gamemodes/zones/show_holder

