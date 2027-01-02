
#> mgs:v5.10.0/lobby/watch/leave
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#			mgs:v5.10.0/lobby/login
#			mgs:v5.10.0/lobby/send_home
#			mgs:v5.10.0/lobby/watch/tick
#

execute unless entity @s[tag=mgs.watching] run return 0
function mgs:v5.10.0/lobby/watch/stop
team leave @s
spectate
title @s actionbar ""

execute store result score #home_mode mgs.data run data get storage mgs:temp _home.gamemode
execute if score #home_mode mgs.data matches 0 run gamemode survival @s
execute if score #home_mode mgs.data matches 1 run gamemode creative @s
execute if score #home_mode mgs.data matches 2 run gamemode adventure @s
function mgs:v5.10.0/lobby/watch/go_home with storage mgs:temp _home

