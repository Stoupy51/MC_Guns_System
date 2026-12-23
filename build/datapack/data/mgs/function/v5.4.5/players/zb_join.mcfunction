
#> mgs:v5.4.5/players/zb_join
#
# @within	mgs:v5.4.5/dialog/close_then
#			string in mgs:v5.4.5/players/row_zombies
#			string in mgs:v5.4.5/zombies/show_setup
#

execute if score @s mgs.mp.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.leave_your_current_game_first","fallback":"Leave your current game first!","color":"red"}]
execute if score @s mgs.mi.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.leave_your_current_game_first","fallback":"Leave your current game first!","color":"red"}]
execute unless score @s mgs.zb.in_game matches 1 unless data storage mgs:zombies game{state:"lobby"} unless data storage mgs:zombies game{state:"ended"} run function mgs:v5.4.5/zombies/join_game
scoreboard players set @s mgs.zb.in_game 1
team join mgs.zombies @s
tellraw @s ["",{"translate":"mgs.joined_the","fallback":"Joined the ","color":"white"},{"translate":"mgs.zombies_game","fallback":"Zombies game","color":"dark_green","bold":true}]

