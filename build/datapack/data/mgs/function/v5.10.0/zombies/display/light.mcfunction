
#> mgs:v5.10.0/zombies/display/light
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/power/turn_on [ as @e[type=minecraft:item_display,tag=mgs.unpowered] ]
#			mgs:v5.10.0/zombies/perks/update_quick_revive [ as @e[type=minecraft:item_display,tag=...] ]
#

data modify entity @s item.components."minecraft:item_model" set from entity @s item.components."minecraft:custom_data".mgs.lit_model
data remove entity @s brightness
tag @s remove mgs.unpowered

