
#> mgs:v5.10.0/multiplayer/gamemodes/demo/show_defuse
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/demo/site_defuse_tick
#

scoreboard players operation #gauge mgs.data = #demo_prog_shown mgs.data
scoreboard players operation #gauge mgs.data *= #30 mgs.data
scoreboard players operation #gauge mgs.data /= #100 mgs.data
execute unless score #gauge mgs.data matches 0.. run scoreboard players set #gauge mgs.data 0
execute if score #gauge mgs.data matches 30.. run scoreboard players set #gauge mgs.data 30
execute store result storage mgs:temp gauge.steps int 1 run scoreboard players get #gauge mgs.data
function mgs:v5.10.0/shared/set_gauge with storage mgs:temp gauge
execute as @a[tag=mgs.demo_defuser] run function mgs:v5.10.0/multiplayer/gamemodes/bomb/show_defuse

