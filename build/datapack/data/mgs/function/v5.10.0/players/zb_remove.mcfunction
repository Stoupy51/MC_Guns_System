
#> mgs:v5.10.0/players/zb_remove
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/players/row_zombies
#

execute unless data storage mgs:zombies game{state:"lobby"} if score @s mgs.zb.in_game matches 1 run function mgs:v5.10.0/zombies/reset_player
scoreboard players set @s mgs.zb.in_game 0
scoreboard players set @s mgs.lobby.queue 0
team leave @s
execute if data storage mgs:zombies game{state:"active"} run function mgs:v5.10.0/lobby/watch/zombies/join
tellraw @s [{"translate":"mgs.removed_from_the_zombies_game","fallback":"Removed from the zombies game","color":"gray"}]

