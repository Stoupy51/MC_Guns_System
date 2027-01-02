
#> mgs:v5.10.0/zombies/mystery_box/give_result
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/collect
#

scoreboard players set #wb_price mgs.data 0
execute if data storage mgs:zombies mystery_box.result{weapon_id:"monkey_bomb"} run return run function mgs:v5.10.0/zombies/wallbuys/give_tactical {weapon_id:"monkey_bomb"}

data modify storage mgs:temp _wb_weapon set from storage mgs:zombies mystery_box.result
data modify storage mgs:temp _wb_weapon.name set from storage mgs:zombies mystery_box.result.weapon_id
function mgs:v5.10.0/zombies/wallbuys/process_purchase with storage mgs:temp _wb_weapon
execute if data storage mgs:zombies mystery_box.result.dual_wield run function mgs:v5.10.0/zombies/mystery_box/give_pair with storage mgs:zombies mystery_box.result

# The gun may be in hand already, and the actionbar reads the reserve of the last switch or reload.
function mgs:v5.10.0/utils/copy_gun_data
function mgs:v5.10.0/ammo/compute_reserve

