
#> mgs:v5.4.5/players/mi_remove
#
# @within	mgs:v5.4.5/dialog/close_then
#			string in mgs:v5.4.5/players/row_missions
#

execute unless data storage mgs:missions game{state:"lobby"} if score @s mgs.mi.in_game matches 1 run function mgs:v5.4.5/missions/reset_player
scoreboard players set @s mgs.mi.in_game 0
scoreboard players set @s mgs.mp.team 0
team leave @s
execute if data storage mgs:missions game{state:"active"} run gamemode spectator @s
tellraw @s [{"translate":"mgs.removed_from_the_mission","fallback":"Removed from the mission","color":"gray"}]

