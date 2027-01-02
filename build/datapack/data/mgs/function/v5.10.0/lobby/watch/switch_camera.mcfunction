
#> mgs:v5.10.0/lobby/watch/switch_camera
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute unless entity @s[tag=mgs.watching] run return 0
execute store success score @s mgs.watch.follows unless score @s mgs.watch.follows matches 1
execute if score @s mgs.watch.follows matches 1 run return 0
spectate
title @s actionbar {"translate":"mgs.free_camera_2","fallback":"Free camera","color":"aqua"}

