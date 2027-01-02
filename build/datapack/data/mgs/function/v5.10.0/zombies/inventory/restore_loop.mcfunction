
#> mgs:v5.10.0/zombies/inventory/restore_loop
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/inventory/restore_inventory
#			mgs:v5.10.0/zombies/inventory/restore_loop
#

data modify storage mgs:temp _restore.item set from storage mgs:temp _restore.items[0]
data modify storage mgs:temp _restore.slot set from storage mgs:temp _restore.item.Slot
data remove storage mgs:temp _restore.item.Slot
data modify entity @n[type=minecraft:item_display,tag=mgs.inv_restore] item set from storage mgs:temp _restore.item
function mgs:v5.10.0/zombies/inventory/restore_slot with storage mgs:temp _restore

data remove storage mgs:temp _restore.items[0]
execute if data storage mgs:temp _restore.items[0] run function mgs:v5.10.0/zombies/inventory/restore_loop

