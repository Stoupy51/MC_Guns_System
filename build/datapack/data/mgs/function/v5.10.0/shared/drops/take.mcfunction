
#> mgs:v5.10.0/shared/drops/take
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/drops/collect
#

execute if score #pick_g0 mgs.data matches 0 run item replace entity @s hotbar.1 from entity @n[type=minecraft:item_display,tag=mgs.dropped_gun,distance=..3] contents
execute if score #pick_g0 mgs.data matches 1 run item replace entity @s hotbar.2 from entity @n[type=minecraft:item_display,tag=mgs.dropped_gun,distance=..3] contents
playsound minecraft:entity.item.pickup player @a[distance=..24] ~ ~ ~
kill @n[type=minecraft:item_display,tag=mgs.dropped_gun,distance=..3]
kill @e[tag=bs.interaction.target]

