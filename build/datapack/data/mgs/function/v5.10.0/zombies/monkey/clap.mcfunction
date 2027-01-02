
#> mgs:v5.10.0/zombies/monkey/clap
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/monkey/play
#

data modify entity @s item.components."minecraft:item_model" set value "mgs:monkey_bomb_clap"
playsound mgs:zombies/monkey_bomb/cymbals ambient @a[distance=..32] ~ ~ ~ 2
particle minecraft:note ~ ~0.7 ~ 0.3 0.1 0.3 1 1 force @a[distance=..32]

