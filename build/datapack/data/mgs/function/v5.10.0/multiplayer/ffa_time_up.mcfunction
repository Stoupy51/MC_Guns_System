
#> mgs:v5.10.0/multiplayer/ffa_time_up
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/time_up
#

tellraw @a[scores={mgs.mp.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.times_up","fallback":"Time's up!","color":"gold"}]

scoreboard players set #max_kills mgs.data 0
scoreboard players operation #max_kills mgs.data > @a[scores={mgs.mp.in_game=1}] mgs.mp.kills

# A lead shared by several players is a draw, and so is a match without a kill.
scoreboard players set #ffa_leaders mgs.data 0
execute as @a[scores={mgs.mp.in_game=1,mgs.mp.kills=1..}] if score @s mgs.mp.kills = #max_kills mgs.data run scoreboard players add #ffa_leaders mgs.data 1
execute unless score #ffa_leaders mgs.data matches 1 run return run function mgs:v5.10.0/multiplayer/game_draw
execute as @a[scores={mgs.mp.in_game=1}] if score @s mgs.mp.kills = #max_kills mgs.data run function mgs:v5.10.0/multiplayer/gamemodes/ffa/player_wins

