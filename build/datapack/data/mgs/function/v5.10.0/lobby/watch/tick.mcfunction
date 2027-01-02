
#> mgs:v5.10.0/lobby/watch/tick
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#

# The game they joined has already given them its team.
execute if score @s mgs.mp.in_game matches 1 run return run function mgs:v5.10.0/lobby/watch/stop
execute if score @s mgs.zb.in_game matches 1 run return run function mgs:v5.10.0/lobby/watch/stop
execute if score @s mgs.mi.in_game matches 1 run return run function mgs:v5.10.0/lobby/watch/stop
execute unless entity @s[gamemode=spectator] run team leave @s
execute unless entity @s[gamemode=spectator] run return run function mgs:v5.10.0/lobby/watch/stop

execute if score @s mgs.mp.in_game matches 2 if entity @a[scores={mgs.mp.in_game=1}] unless data storage mgs:multiplayer game{state:"lobby"} run return run function mgs:v5.10.0/lobby/watch/multiplayer/tick
execute if score @s mgs.zb.in_game matches 2 if entity @a[scores={mgs.zb.in_game=1}] unless data storage mgs:zombies game{state:"lobby"} run return run function mgs:v5.10.0/lobby/watch/zombies/tick
execute if score @s mgs.mi.in_game matches 2 if entity @a[scores={mgs.mi.in_game=1}] unless data storage mgs:missions game{state:"lobby"} run return run function mgs:v5.10.0/lobby/watch/missions/tick
function mgs:v5.10.0/lobby/watch/leave

