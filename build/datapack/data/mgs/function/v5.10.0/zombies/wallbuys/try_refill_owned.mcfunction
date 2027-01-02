
#> mgs:v5.10.0/zombies/wallbuys/try_refill_owned
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/process_purchase with storage mgs:temp _wb_weapon
#
# @args		weapon_id (unknown)
#			magazine_id (unknown)
#

$function mgs:v5.10.0/zombies/wallbuys/check_same_weapon_slot {slot:1,weapon_id:"$(weapon_id)"}
$execute if score #wb_same_weapon mgs.data matches 1 run return run function mgs:v5.10.0/zombies/wallbuys/refill_owned {slot:1,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}

$function mgs:v5.10.0/zombies/wallbuys/check_same_weapon_slot {slot:2,weapon_id:"$(weapon_id)"}
$execute if score #wb_same_weapon mgs.data matches 1 run return run function mgs:v5.10.0/zombies/wallbuys/refill_owned {slot:2,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}

$function mgs:v5.10.0/zombies/wallbuys/check_same_weapon_slot {slot:3,weapon_id:"$(weapon_id)"}
$execute if score #wb_same_weapon mgs.data matches 1 run return run function mgs:v5.10.0/zombies/wallbuys/refill_owned {slot:3,weapon_id:"$(weapon_id)",magazine_id:"$(magazine_id)"}

