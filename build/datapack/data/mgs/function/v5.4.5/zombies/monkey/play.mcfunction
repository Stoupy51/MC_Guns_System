
#> mgs:v5.4.5/zombies/monkey/play
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/zombies/monkey/tick
#

scoreboard players operation @s mgs.monkey_beat += #tick_delta mgs.data
execute if score @s mgs.monkey_beat matches 9.. run scoreboard players remove @s mgs.monkey_beat 9
execute if score @s mgs.monkey_beat matches 0 run return run function mgs:v5.4.5/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 4 run return run function mgs:v5.4.5/zombies/monkey/clap
execute if score @s mgs.monkey_beat matches 2 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"
execute if score @s mgs.monkey_beat matches 6 run data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb"

