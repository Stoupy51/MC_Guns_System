
#> mgs:v5.10.0/multiplayer/gamemodes/snd/late_join
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/join_game
#

execute if data storage mgs:multiplayer game{state:"preparing"} run return run tag @s add mgs.snd_alive
execute unless score #snd_round_active mgs.data matches 1 run return 0
gamemode spectator @s
scoreboard players set @s mgs.mp.spectate_timer 1000000
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.you_will_play_from_the_next_round","fallback":"You will play from the next round.","color":"yellow"}]

