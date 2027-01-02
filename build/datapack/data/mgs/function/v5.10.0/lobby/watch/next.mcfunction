
#> mgs:v5.10.0/lobby/watch/next
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/watch/follow
#

scoreboard players set #watch_first mgs.data 2147483647
scoreboard players set #watch_next mgs.data 2147483647
scoreboard players operation #watch_first mgs.data < @a[tag=mgs.watch_seen] bs.id
execute as @a[tag=mgs.watch_seen] if score @s bs.id > #watched mgs.data run scoreboard players operation #watch_next mgs.data < @s bs.id
execute if score #watch_next mgs.data matches 2147483647 run scoreboard players operation #watch_next mgs.data = #watch_first mgs.data

tag @a remove mgs.watched
execute as @a[tag=mgs.watch_seen] if score @s bs.id = #watch_next mgs.data run tag @s add mgs.watched

