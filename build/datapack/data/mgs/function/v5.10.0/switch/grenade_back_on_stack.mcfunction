
#> mgs:v5.10.0/switch/grenade_back_on_stack
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/switch/fire_mode_on_dropped_weapon [ as @e[type=item,distance=..3,sort=nearest,nbt={...}] ]
#

execute if score #weapon_back mgs.data matches 1 run return 0
data modify storage mgs:temp dropped_model set from storage mgs:gun SelectedItem.components."minecraft:item_model"
execute store success score #other_grenade mgs.data run data modify storage mgs:temp dropped_model set from entity @s Item.components."minecraft:item_model"
execute if score #other_grenade mgs.data matches 1 run return 0

execute on origin if entity @s[tag=mgs.to_pickup] run scoreboard players set #weapon_back mgs.data 1
execute if score #weapon_back mgs.data matches 0 run return 0
item modify entity @p[tag=mgs.to_pickup] weapon.mainhand {type:"minecraft:set_count",count:1,add:true}
kill @s

