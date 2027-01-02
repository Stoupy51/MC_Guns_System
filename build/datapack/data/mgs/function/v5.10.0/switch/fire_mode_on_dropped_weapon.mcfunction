
#> mgs:v5.10.0/switch/fire_mode_on_dropped_weapon
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/switch/check_fire_mode_on_drop
#

scoreboard players set #weapon_back mgs.data 0
tag @s add mgs.to_pickup
execute store success score #hand_full mgs.data if items entity @s weapon.mainhand *
execute if score #hand_full mgs.data matches 0 as @e[type=item,distance=..3,sort=nearest,nbt={Item:{components:{"minecraft:custom_data":{mgs:{gun:true}}}}}] run function mgs:v5.10.0/switch/weapon_back_to_mainhand
function mgs:v5.10.0/utils/copy_gun_data
execute if score #hand_full mgs.data matches 1 if data storage mgs:gun all.stats.grenade_type as @e[type=item,distance=..3,sort=nearest,nbt={Item:{components:{"minecraft:custom_data":{mgs:{gun:true}}}}}] run function mgs:v5.10.0/switch/grenade_back_on_stack
tag @s remove mgs.to_pickup

# A single-mode weapon has nothing to cycle. A hand still full dropped something else, from the inventory screen.
execute if score #hand_full mgs.data matches 1 run return 0
execute unless data storage mgs:gun all.stats.fire_modes[1] run return 0
function mgs:v5.10.0/switch/do_toggle_fire_mode

