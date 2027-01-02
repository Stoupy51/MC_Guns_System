
#> mgs:v5.10.0/zombies/mystery_box/give_pair
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/give_result with storage mgs:zombies mystery_box.result
#
# @args		weapon_id (unknown)
#

$execute if items entity @s hotbar.* *[custom_data~{mgs:{stats:{base_weapon:"$(weapon_id)",dual_wield:{}}}}] run return 0
$execute if items entity @s hotbar.1 *[custom_data~{mgs:{gun:true,stats:{base_weapon:"$(weapon_id)"}}}] run return run function mgs:v5.10.0/zombies/mystery_box/pair_slot {slot:1}
$execute if items entity @s hotbar.2 *[custom_data~{mgs:{gun:true,stats:{base_weapon:"$(weapon_id)"}}}] run return run function mgs:v5.10.0/zombies/mystery_box/pair_slot {slot:2}
$execute if items entity @s hotbar.3 *[custom_data~{mgs:{gun:true,stats:{base_weapon:"$(weapon_id)"}}}] run return run function mgs:v5.10.0/zombies/mystery_box/pair_slot {slot:3}

