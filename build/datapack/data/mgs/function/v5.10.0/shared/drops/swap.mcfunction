
#> mgs:v5.10.0/shared/drops/swap
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/drops/collect
#

# The bullets of the held gun live in the scores, so they go back on the item first.
function mgs:v5.10.0/ammo/update_old_weapon
item replace entity B5-0-0-0-3 contents from entity @s hotbar.1
execute if score #pick_sel mgs.data matches 2 run item replace entity B5-0-0-0-3 contents from entity @s hotbar.2
data modify storage mgs:temp _swapw set from entity B5-0-0-0-3 item

execute if score #pick_sel mgs.data matches 1 run item replace entity @s hotbar.1 from entity @n[type=minecraft:item_display,tag=mgs.dropped_gun,distance=..3] contents
execute if score #pick_sel mgs.data matches 2 run item replace entity @s hotbar.2 from entity @n[type=minecraft:item_display,tag=mgs.dropped_gun,distance=..3] contents
data modify entity @n[type=minecraft:item_display,tag=mgs.dropped_gun,distance=..3] item set from storage mgs:temp _swapw
playsound minecraft:entity.item.pickup player @a[distance=..24] ~ ~ ~
scoreboard players set @n[type=minecraft:item_display,tag=mgs.dropped_gun,distance=..3] mgs.drop_timer 600
scoreboard players set @n[type=minecraft:interaction,tag=mgs.drop_int,distance=..3] mgs.drop_timer 600

