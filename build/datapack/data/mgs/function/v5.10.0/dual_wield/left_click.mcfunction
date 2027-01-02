
#> mgs:v5.10.0/dual_wield/left_click
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/weapon/left_click
#

execute if entity @s[tag=mgs.reloading] run return 0

# A burst goes on by itself.
execute if score @s mgs.left_burst matches 1.. if score @s mgs.left_pending matches 0.. run return 0
scoreboard players set @s mgs.left_burst 0
scoreboard players set @s mgs.left_held 0
scoreboard players set @s mgs.left_pending 1

