
#> mgs:v5.10.0/zombies/wallbuys/compute_effective_price
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/on_right_click with storage mgs:temp _wb_weapon
#			mgs:v5.10.0/zombies/wallbuys/on_hover with storage mgs:temp _wb_weapon
#
# @args		weapon_id (unknown)
#

scoreboard players set #wb_price_mode mgs.data 0

$function mgs:v5.10.0/zombies/wallbuys/check_same_weapon_slot {slot:1,weapon_id:"$(weapon_id)"}
execute if score #wb_same_weapon mgs.data matches 1 run return run function mgs:v5.10.0/zombies/wallbuys/select_refill_price {slot:1}

$function mgs:v5.10.0/zombies/wallbuys/check_same_weapon_slot {slot:2,weapon_id:"$(weapon_id)"}
execute if score #wb_same_weapon mgs.data matches 1 run return run function mgs:v5.10.0/zombies/wallbuys/select_refill_price {slot:2}

$function mgs:v5.10.0/zombies/wallbuys/check_same_weapon_slot {slot:3,weapon_id:"$(weapon_id)"}
execute if score #wb_same_weapon mgs.data matches 1 run return run function mgs:v5.10.0/zombies/wallbuys/select_refill_price {slot:3}

