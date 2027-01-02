
#> mgs:v5.10.0/multiplayer/gamemodes/snd/watch
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/tick [ at @s ]
#

execute if score @s mgs.mp.team matches 1 run tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=1},gamemode=!spectator] add mgs.watch_seen
execute if score @s mgs.mp.team matches 2 run tag @a[scores={mgs.mp.in_game=1,mgs.mp.team=2},gamemode=!spectator] add mgs.watch_seen

# Nobody left to inform: the dead fly free.
execute unless entity @a[tag=mgs.watch_seen] run return 0
function mgs:v5.10.0/lobby/watch/follow
execute if score #snd_sb_tick mgs.data matches 0 run scoreboard players set #watch_press mgs.data 1
execute if score #watch_press mgs.data matches 1 run function mgs:v5.10.0/multiplayer/gamemodes/snd/show_watched
tag @a remove mgs.watched
tag @a remove mgs.watch_seen

