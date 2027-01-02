
#> mgs:v5.10.0/multiplayer/drop_held_weapon
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/enter_death_spectate [ at @s ]
#			mgs:v5.10.0/missions/enter_death_spectate [ at @s ]
#

execute store result score #drop_sel mgs.data run data get entity @s SelectedItemSlot
execute unless score #drop_sel mgs.data matches 1..2 run scoreboard players set #drop_sel mgs.data 1
execute if score #drop_sel mgs.data matches 1 unless items entity @s hotbar.1 *[custom_data~{mgs:{gun:true}}] run return 0
execute if score #drop_sel mgs.data matches 2 unless items entity @s hotbar.2 *[custom_data~{mgs:{gun:true}}] run return 0

# Its bullets go back on it from the scores. Without its inventory Slot tag, it fits an item_display or item entity.
function mgs:v5.10.0/ammo/update_old_weapon
execute if score #drop_sel mgs.data matches 1 run item replace entity B5-0-0-0-3 contents from entity @s hotbar.1
execute if score #drop_sel mgs.data matches 2 run item replace entity B5-0-0-0-3 contents from entity @s hotbar.2
data modify storage mgs:temp _dropw set from entity B5-0-0-0-3 item

# The bullet count lives in the score; <= 0 makes the drop use half a magazine.
scoreboard players operation #drop_ammo mgs.data = @s mgs.remaining_bullets
function mgs:v5.10.0/shared/drops/drop

