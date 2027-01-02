
#> mgs:v5.10.0/lobby/watch/multiplayer/tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/watch/tick
#

execute unless score @s mgs.watch.follows matches 1 run return 0
tag @a[scores={mgs.mp.in_game=1},gamemode=!spectator] add mgs.watch_seen
execute unless entity @a[tag=mgs.watch_seen] run return 0
function mgs:v5.10.0/lobby/watch/follow
execute if score #watch_press mgs.data matches 1 run tag @s add mgs.watch_knows_key

scoreboard players operation #watch_phase mgs.data = #total_tick mgs.data
scoreboard players operation #watch_phase mgs.data %= #4 mgs.data
execute if score #watch_phase mgs.data matches 0 run function mgs:v5.10.0/lobby/watch/multiplayer/show
tag @a remove mgs.watched
tag @a remove mgs.watch_seen

