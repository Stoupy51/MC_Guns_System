
#> mgs:v5.5.0/multiplayer/gamemodes/snd/watch
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/multiplayer/gamemodes/snd/tick [ at @s ]
#

execute if score @s mgs.mp.team matches 1 run tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=1},gamemode=!spectator] add mgs.snd_mate
execute if score @s mgs.mp.team matches 2 run tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=2},gamemode=!spectator] add mgs.snd_mate

# Nobody left to inform: the dead fly free.
execute unless entity @a[tag=mgs.snd_mate] run return 0
execute store result score #snd_mates mgs.data if entity @a[tag=mgs.snd_mate]

# Once per press.
execute if score #snd_mates mgs.data matches 2.. if predicate mgs:v5.5.0/input/sneak unless entity @s[tag=mgs.snd_sneaks] run function mgs:v5.5.0/multiplayer/gamemodes/snd/watch_next
tag @s remove mgs.snd_sneaks
execute if predicate mgs:v5.5.0/input/sneak run tag @s add mgs.snd_sneaks

# Every tick, since sneaking leaves a camera. `spectate` ignores the one a player already has.
execute at @s run spectate @p[tag=mgs.snd_mate] @s
execute if score #snd_sb_tick mgs.data matches 0 at @s run function mgs:v5.5.0/multiplayer/gamemodes/snd/show_watched
tag @a remove mgs.snd_mate

