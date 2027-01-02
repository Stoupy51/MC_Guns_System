
#> mgs:v5.10.0/zombies/wallbuys/check_mag_not_full
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/refill_owned {slot:"inventory.$(slot)"}
#			mgs:v5.10.0/zombies/wallbuys/select_refill_price {slot:"inventory.$(slot)"}
#
# @args		slot (string)
#

# A missing paired magazine counts as not full.
scoreboard players set #wb_mag_not_full mgs.data 1
$execute unless items entity @s $(slot) *[custom_data~{mgs:{magazine:true}}] run return 0

tag @s add mgs.wb_reading_mag
$execute summon minecraft:item_display run function mgs:v5.10.0/zombies/wallbuys/read_mag_state {slot:"$(slot)"}
tag @s remove mgs.wb_reading_mag
execute if score #wb_mag_rem mgs.data >= #wb_mag_cap mgs.data run scoreboard players set #wb_mag_not_full mgs.data 0

