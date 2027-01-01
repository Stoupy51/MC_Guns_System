
#> mgs:v5.9.1/lobby/watch/stop
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/lobby/watch/tick
#			mgs:v5.9.1/lobby/watch/leave
#

data modify storage mgs:temp _home set value {}
execute store result storage mgs:temp _home.id int 1 run scoreboard players get @s bs.id
function mgs:v5.9.1/lobby/watch/recall with storage mgs:temp _home

tag @s remove mgs.watching
tag @s remove mgs.watch_knows_key
tag @s remove mgs.kc_viewer
execute if score @s mgs.mp.in_game matches 2 run scoreboard players set @s mgs.mp.in_game 0
execute if score @s mgs.zb.in_game matches 2 run scoreboard players set @s mgs.zb.in_game 0
execute if score @s mgs.mi.in_game matches 2 run scoreboard players set @s mgs.mi.in_game 0
function mgs:v5.9.1/lobby/watch/power_up_bars

