
#> mgs:v5.10.0/lobby/watch/remember
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/watch/multiplayer/join
#			mgs:v5.10.0/lobby/watch/zombies/join
#			mgs:v5.10.0/lobby/watch/missions/join
#

execute store result storage mgs:temp _home.id int 1 run scoreboard players get @s bs.id
data modify storage mgs:temp _home.x set from entity @s Pos[0]
data modify storage mgs:temp _home.y set from entity @s Pos[1]
data modify storage mgs:temp _home.z set from entity @s Pos[2]
data modify storage mgs:temp _home.yaw set from entity @s Rotation[0]
data modify storage mgs:temp _home.pitch set from entity @s Rotation[1]
data modify storage mgs:temp _home.dimension set from entity @s Dimension
data modify storage mgs:temp _home.gamemode set from entity @s playerGameType
function mgs:v5.10.0/lobby/watch/remember_as with storage mgs:temp _home

