
#> mgs:v5.10.0/utils/copy_gun_data
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/set_pending_clicks
#			mgs:v5.10.0/player/swap_and_reload
#			mgs:v5.10.0/weapon/left_click
#			mgs:v5.10.0/switch/fire_mode_on_dropped_weapon
#			mgs:v5.10.0/dual_wield/add_twin
#			mgs:zombies/bonus/max_ammo
#			mgs:v5.10.0/zombies/mystery_box/give_result
#			mgs:v5.10.0/zombies/pap/upgrade_core
#			mgs:v5.10.0/zombies/wallbuys/on_right_click
#

data remove storage mgs:gun all
data modify storage mgs:gun SelectedItem set value {id:""}
execute unless items entity @s weapon.mainhand *[custom_data~{mgs:{}}] run return 0
item replace entity B5-0-0-0-3 contents from entity @s weapon.mainhand
data modify storage mgs:gun SelectedItem set from entity B5-0-0-0-3 item
data modify storage mgs:gun all set from storage mgs:gun SelectedItem.components."minecraft:custom_data".mgs

