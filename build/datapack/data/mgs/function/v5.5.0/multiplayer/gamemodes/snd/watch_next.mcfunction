
#> mgs:v5.5.0/multiplayer/gamemodes/snd/watch_next
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/multiplayer/gamemodes/snd/watch
#

scoreboard players operation #snd_watched mgs.data = @p[tag=mgs.snd_mate] bs.id
scoreboard players set #snd_first mgs.data 2147483647
scoreboard players set #snd_next mgs.data 2147483647
scoreboard players operation #snd_first mgs.data < @a[tag=mgs.snd_mate] bs.id
execute as @a[tag=mgs.snd_mate] if score @s bs.id > #snd_watched mgs.data run scoreboard players operation #snd_next mgs.data < @s bs.id
execute if score #snd_next mgs.data matches 2147483647 run scoreboard players operation #snd_next mgs.data = #snd_first mgs.data

tag @s add mgs.snd_watcher
execute as @a[tag=mgs.snd_mate] if score @s bs.id = #snd_next mgs.data run spectate @s @a[tag=mgs.snd_watcher,limit=1]
tag @s remove mgs.snd_watcher
execute at @s run function mgs:v5.5.0/multiplayer/gamemodes/snd/show_watched

