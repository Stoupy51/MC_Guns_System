
#> mgs:v5.10.0/zombies/wallbuys/give_missing_mag
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/refill_owned {slot:$(slot),magazine_id:"$(magazine_id)"}
#
# @args		slot (int)
#			magazine_id (string)
#

$loot replace entity @s inventory.$(slot) loot mgs:i/$(magazine_id)
$execute if items entity @s inventory.$(slot) *[custom_data~{mgs:{magazine:true}}] run function mgs:v5.10.0/zombies/inventory/scale_magazine_slot {slot:"inventory.$(slot)",index:$(slot),remaining_multiplier:1}

