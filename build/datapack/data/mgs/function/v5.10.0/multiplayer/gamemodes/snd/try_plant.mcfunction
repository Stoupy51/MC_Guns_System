
#> mgs:v5.10.0/multiplayer/gamemodes/snd/try_plant
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/tick [ at @s ]
#

scoreboard players set #snd_channeling mgs.data 1
scoreboard players operation #gauge mgs.data = #snd_plant_progress mgs.data
scoreboard players operation #gauge mgs.data *= #30 mgs.data
scoreboard players operation #gauge mgs.data /= #100 mgs.data
execute unless score #gauge mgs.data matches 0.. run scoreboard players set #gauge mgs.data 0
execute if score #gauge mgs.data matches 30.. run scoreboard players set #gauge mgs.data 30
execute store result storage mgs:temp gauge.steps int 1 run scoreboard players get #gauge mgs.data
function mgs:v5.10.0/shared/set_gauge with storage mgs:temp gauge
function mgs:v5.10.0/multiplayer/gamemodes/bomb/show_plant

