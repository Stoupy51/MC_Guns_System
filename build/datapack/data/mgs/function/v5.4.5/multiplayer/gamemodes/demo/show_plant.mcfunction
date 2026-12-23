
#> mgs:v5.4.5/multiplayer/gamemodes/demo/show_plant
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/multiplayer/gamemodes/demo/site_plant_tick
#

scoreboard players operation #gauge mgs.data = #demo_prog_shown mgs.data
scoreboard players operation #gauge mgs.data *= #30 mgs.data
scoreboard players operation #gauge mgs.data /= #50 mgs.data
execute unless score #gauge mgs.data matches 0.. run scoreboard players set #gauge mgs.data 0
execute if score #gauge mgs.data matches 30.. run scoreboard players set #gauge mgs.data 30
execute store result storage mgs:temp gauge.steps int 1 run scoreboard players get #gauge mgs.data
function mgs:v5.4.5/shared/set_gauge with storage mgs:temp gauge
execute as @a[tag=mgs.demo_atk,predicate=mgs:v5.4.5/is_sneaking,gamemode=!spectator,distance=..3.0] run function mgs:v5.4.5/multiplayer/gamemodes/bomb/show_plant

