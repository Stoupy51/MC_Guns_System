
#> mgs:v5.10.0/zombies/hurt_player/scale
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/hurt_player/goes_down
#

execute store result score #difficulty mgs.data run difficulty
execute if score #difficulty mgs.data matches 1 if score #zb_hit mgs.data matches 2001.. run scoreboard players add #zb_hit mgs.data 2000
execute if score #difficulty mgs.data matches 1 if score #zb_hit mgs.data matches 4001.. run scoreboard players operation #zb_hit mgs.data /= #2 mgs.data
execute if score #difficulty mgs.data matches 3 run scoreboard players operation #zb_hit mgs.data *= #3 mgs.data
execute if score #difficulty mgs.data matches 3 run scoreboard players operation #zb_hit mgs.data /= #2 mgs.data

