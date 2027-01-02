
#> mgs:v5.10.0/multiplayer/return_to_death_spot
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/on_respawn
#			mgs:v5.10.0/multiplayer/on_respawn
#

data modify storage mgs:temp _death set value {}
data modify storage mgs:temp _death.dimension set from entity @s LastDeathLocation.dimension
execute store result storage mgs:temp _death.x int 1 run data get entity @s LastDeathLocation.pos[0]
execute store result storage mgs:temp _death.y int 1 run data get entity @s LastDeathLocation.pos[1]
execute store result storage mgs:temp _death.z int 1 run data get entity @s LastDeathLocation.pos[2]
execute if data storage mgs:temp _death.dimension run function mgs:v5.10.0/multiplayer/tp_to_death_spot with storage mgs:temp _death

