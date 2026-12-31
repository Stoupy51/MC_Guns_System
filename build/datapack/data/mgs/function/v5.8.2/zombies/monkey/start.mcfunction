
#> mgs:v5.8.2/zombies/monkey/start
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/zombies/monkey/tick
#

tag @s add mgs.monkey_plays
scoreboard players set @s mgs.data 152
scoreboard players set @s mgs.monkey_beat 49
playsound mgs:zombies/monkey_bomb/song ambient @a[distance=..48] ~ ~ ~ 3

