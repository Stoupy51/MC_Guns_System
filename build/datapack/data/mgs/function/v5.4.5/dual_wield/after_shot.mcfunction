
#> mgs:v5.4.5/dual_wield/after_shot
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/player/right_click
#

execute if score #shot_hand mgs.data matches 2 run function mgs:v5.4.5/utils/copy_gun_data
scoreboard players set #shot_hand mgs.data 0

