
#> mgs:v5.10.0/lobby/watch/follow
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/watch
#			mgs:v5.10.0/lobby/watch/multiplayer/tick
#			mgs:v5.10.0/lobby/watch/zombies/tick
#			mgs:v5.10.0/lobby/watch/missions/tick
#

scoreboard players operation #watched mgs.data = @s mgs.watch.id
execute as @a[tag=mgs.watch_seen] if score @s bs.id = #watched mgs.data run tag @s add mgs.watched

# Once per press.
scoreboard players set #watch_press mgs.data 0
execute if predicate mgs:v5.10.0/input/sneak unless entity @s[tag=mgs.watch_sneaks] run scoreboard players set #watch_press mgs.data 1
tag @s remove mgs.watch_sneaks
execute if predicate mgs:v5.10.0/input/sneak run tag @s add mgs.watch_sneaks
execute if score #watch_press mgs.data matches 1 run function mgs:v5.10.0/lobby/watch/next

# At first, and when the one they watched is gone: the nearest.
execute unless entity @a[tag=mgs.watched] at @s run tag @p[tag=mgs.watch_seen] add mgs.watched
scoreboard players operation @s mgs.watch.id = @a[tag=mgs.watched,limit=1] bs.id

# Every tick, since sneaking leaves a camera. `spectate` ignores the one a player already has.
tag @s add mgs.watcher
execute as @a[tag=mgs.watched,limit=1] run spectate @s @a[tag=mgs.watcher,limit=1]
tag @s remove mgs.watcher

