
#> mgs:v5.10.0/multiplayer/timer_display
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/game_tick
#

execute store result score #timer_sec mgs.data run scoreboard players get #mp_timer mgs.data
scoreboard players operation #timer_sec mgs.data /= #20 mgs.data
execute store result score #timer_min mgs.data run scoreboard players get #timer_sec mgs.data
scoreboard players operation #timer_min mgs.data /= #60 mgs.data
scoreboard players operation #timer_mod mgs.data = #timer_sec mgs.data
scoreboard players operation #timer_mod mgs.data %= #60 mgs.data

# Zero-padded seconds for the sidebar.
scoreboard players operation #timer_tens mgs.data = #timer_mod mgs.data
scoreboard players operation #timer_tens mgs.data /= #10 mgs.data
scoreboard players operation #timer_ones mgs.data = #timer_mod mgs.data
scoreboard players operation #timer_ones mgs.data %= #10 mgs.data

execute unless data storage mgs:multiplayer game{gamemode:"ffa"} run function #bs.sidebar:refresh {objective:"mgs.sidebar"}
execute if data storage mgs:multiplayer game{gamemode:"ffa"} run function mgs:v5.10.0/multiplayer/gamemodes/ffa/sidebar

