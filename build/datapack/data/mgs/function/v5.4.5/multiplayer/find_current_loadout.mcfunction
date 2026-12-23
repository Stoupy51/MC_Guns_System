
#> mgs:v5.4.5/multiplayer/find_current_loadout
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/multiplayer/select_class
#

execute store result storage mgs:temp _target.id int 1 run scoreboard players operation #class_trigger mgs.data *= #minus_one mgs.data
scoreboard players set #class_trigger mgs.data 0
function mgs:v5.4.5/multiplayer/custom/find with storage mgs:temp _target
execute if data storage mgs:temp _loadout run function mgs:v5.4.5/multiplayer/show_current_loadout with storage mgs:temp _loadout

