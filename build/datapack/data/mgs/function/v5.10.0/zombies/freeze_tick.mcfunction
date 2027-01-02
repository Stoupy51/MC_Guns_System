
#> mgs:v5.10.0/zombies/freeze_tick
#
# @within	mgs:v5.10.0/tick
#			mgs:v5.10.0/dialog/close_then
#

execute unless score #in_zombies_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"zombies",fn:"mgs:v5.10.0/zombies/freeze_tick"}

execute if score #zb_freeze mgs.data matches 2 run return run function mgs:v5.10.0/zombies/suspended_tick
scoreboard players add #zb_freeze_msg mgs.data 1
execute if score #zb_freeze_msg mgs.data matches 20.. run scoreboard players set #zb_freeze_msg mgs.data 0
execute if score #zb_freeze_msg mgs.data matches 0 as @a[scores={mgs.zb.in_game=1}] run function mgs:v5.10.0/zombies/show_frozen

