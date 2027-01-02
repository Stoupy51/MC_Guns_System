
#> mgs:v5.10.0/multiplayer/apply_custom_class
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/apply_class
#

scoreboard players operation #loadout_id mgs.data = @s mgs.mp.class
scoreboard players operation #loadout_id mgs.data *= #minus_one mgs.data
execute store result storage mgs:temp _target.id int 1 run scoreboard players get #loadout_id mgs.data
function mgs:v5.10.0/multiplayer/custom/find with storage mgs:temp _target
execute unless data storage mgs:temp _loadout run return run function mgs:v5.10.0/multiplayer/replace_lost_class

# Same layout as a standard class. A loadout saved before knife camos has none, and apply_class_dynamic defaults it.
data modify storage mgs:temp current_class set value {slots:[],perks:[]}
data modify storage mgs:temp current_class.slots set from storage mgs:temp _loadout.slots
data modify storage mgs:temp current_class.perks set from storage mgs:temp _loadout.perks
data modify storage mgs:temp current_class.knife_camo set from storage mgs:temp _loadout.knife_camo
function mgs:v5.10.0/multiplayer/apply_class_dynamic

