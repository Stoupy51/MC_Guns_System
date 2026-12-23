
#> mgs:v5.4.5/switch/fire_mode_on_dropped_weapon
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/switch/check_fire_mode_on_drop
#

# Something else was dropped, from the inventory screen: the hand still holds its gun.
execute if items entity @s weapon.mainhand * run return 0

# The nearest dropped gun. A single-mode weapon has nothing to cycle.
tag @s add mgs.to_pickup
execute as @n[type=item,distance=..3,nbt={Item:{components:{"minecraft:custom_data":{mgs:{gun:true}}}}}] run function mgs:v5.4.5/switch/weapon_back_to_mainhand
tag @s remove mgs.to_pickup
function mgs:v5.4.5/utils/copy_gun_data
execute unless data storage mgs:gun all.stats.fire_modes[1] run return 0
function mgs:v5.4.5/switch/do_toggle_fire_mode

