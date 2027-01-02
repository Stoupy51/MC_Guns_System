
#> mgs:v5.10.0/zombies/display/dim
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/display/await_power
#			mgs:v5.10.0/zombies/perks/update_quick_revive [ as @e[type=minecraft:item_display,tag=...] ]
#

data modify entity @s item.components."minecraft:item_model" set from entity @s item.components."minecraft:custom_data".mgs.unlit_model
data modify entity @s brightness set value {sky:0,block:1}
tag @s add mgs.unpowered

