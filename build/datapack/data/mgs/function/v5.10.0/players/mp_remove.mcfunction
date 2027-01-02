
#> mgs:v5.10.0/players/mp_remove
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/players/row_multiplayer
#

execute unless data storage mgs:multiplayer game{state:"lobby"} if score @s mgs.mp.in_game matches 1 run function mgs:v5.10.0/multiplayer/reset_player
scoreboard players set @s mgs.mp.team 0
scoreboard players set @s mgs.mp.in_game 0
scoreboard players set @s mgs.lobby.queue 0
team leave @s
execute if data storage mgs:multiplayer game{state:"active"} run function mgs:v5.10.0/lobby/watch/multiplayer/join
tellraw @s [{"translate":"mgs.removed_from_the_game","fallback":"Removed from the game","color":"gray"}]

