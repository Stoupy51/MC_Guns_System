
#> mgs:v5.10.0/zombies/monkey/tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/tick [ at @s ]
#

execute if entity @s[tag=mgs.monkey_plays] run function mgs:v5.10.0/zombies/monkey/play
execute if entity @s[tag=mgs.monkey_landed,tag=!mgs.monkey_plays] if score #gr_speed mgs.data matches ..300 run function mgs:v5.10.0/zombies/monkey/start

# Outside a zombies game the monkey is a long-fuse frag.
execute unless data storage mgs:zombies game{state:"active"} run return 0

scoreboard players operation #monkey_phase mgs.data = #total_tick mgs.data
scoreboard players operation #monkey_phase mgs.data %= #20 mgs.data

# Twice a second, nearby zombies are sent to the monkey through the escort taxi.
execute if score #monkey_phase mgs.data matches 0 run function mgs:v5.10.0/zombies/monkey/attract
execute if score #monkey_phase mgs.data matches 10 run function mgs:v5.10.0/zombies/monkey/attract

