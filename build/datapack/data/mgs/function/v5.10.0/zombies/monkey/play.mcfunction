
#> mgs:v5.10.0/zombies/monkey/play
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/monkey/tick
#

scoreboard players operation @s mgs.monkey_beat += #tick_delta mgs.data
execute if score @s mgs.monkey_beat matches 50.. run scoreboard players remove @s mgs.monkey_beat 50
function mgs:v5.10.0/zombies/monkey/dance
execute if score @s mgs.monkey_beat matches 0 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 4 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 9 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 13 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 18 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 23 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 27 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 32 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 36 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 41 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 45 run return run function mgs:v5.10.0/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 2 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 6 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 11 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 15 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 20 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 25 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 29 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 34 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 38 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 43 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 47 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"

