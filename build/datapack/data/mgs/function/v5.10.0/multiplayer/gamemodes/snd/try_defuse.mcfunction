
#> mgs:v5.10.0/multiplayer/gamemodes/snd/try_defuse
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/tick [ at @s ]
#

execute if score #snd_attackers mgs.data matches 1 unless score @s mgs.mp.team matches 2 run return fail
execute if score #snd_attackers mgs.data matches 2 unless score @s mgs.mp.team matches 1 run return fail

# The tick owns the increment, so extra defenders give cover, not a faster defuse; the fuse keeps running.
scoreboard players set #snd_channeling mgs.data 1
tag @s add mgs.xp_earner
scoreboard players operation #gauge mgs.data = #snd_defuse_progress mgs.data
scoreboard players operation #gauge mgs.data *= #30 mgs.data
scoreboard players operation #gauge mgs.data /= #150 mgs.data
execute unless score #gauge mgs.data matches 0.. run scoreboard players set #gauge mgs.data 0
execute if score #gauge mgs.data matches 30.. run scoreboard players set #gauge mgs.data 30
execute store result storage mgs:temp gauge.steps int 1 run scoreboard players get #gauge mgs.data
function mgs:v5.10.0/shared/set_gauge with storage mgs:temp gauge
function mgs:v5.10.0/multiplayer/gamemodes/bomb/show_defuse

