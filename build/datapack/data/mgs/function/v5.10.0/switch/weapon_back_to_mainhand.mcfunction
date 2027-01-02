
#> mgs:v5.10.0/switch/weapon_back_to_mainhand
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/switch/fire_mode_on_dropped_weapon [ as @e[type=item,distance=..3,sort=nearest,nbt={...}] ]
#

execute if score #weapon_back mgs.data matches 1 run return 0
execute on origin if entity @s[tag=mgs.to_pickup] run scoreboard players set #weapon_back mgs.data 1
execute if score #weapon_back mgs.data matches 0 run return 0
item replace entity @p[tag=mgs.to_pickup] weapon.mainhand from entity @s contents
kill @s

