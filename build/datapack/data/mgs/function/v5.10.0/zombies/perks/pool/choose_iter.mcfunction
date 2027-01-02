
#> mgs:v5.10.0/zombies/perks/pool/choose_iter
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/perks/pool/choose
#			mgs:v5.10.0/zombies/perks/pool/choose_iter
#

# At most one full loop.
scoreboard players add #pool_tries mgs.data 1
execute if score #pool_tries mgs.data matches 15.. run return 0
execute if score #pool_chosen mgs.data matches 0.. run return 0

execute if score #pool_roll mgs.data matches 0 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"juggernog"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 1 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"speed_cola"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 2 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"double_tap"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 3 unless score @n[tag=mgs.pool_target] mgs.zb.qr_uses matches 3.. run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"quick_revive"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 4 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"mule_kick"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 5 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"stamin_up"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 6 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"phd_flopper"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 7 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"deadshot"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 8 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"timeslip"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 9 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"electric_cherry"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 10 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"tombstone"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 11 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"whos_who"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 12 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"dying_wish"}
execute if score #pool_chosen mgs.data matches 0.. run return 0
execute if score #pool_roll mgs.data matches 13 run function mgs:v5.10.0/zombies/perks/pool/try_index {perk_id:"widows_wine"}
execute if score #pool_chosen mgs.data matches 0.. run return 0

scoreboard players add #pool_roll mgs.data 1
execute if score #pool_roll mgs.data matches 14.. run scoreboard players set #pool_roll mgs.data 0
function mgs:v5.10.0/zombies/perks/pool/choose_iter

