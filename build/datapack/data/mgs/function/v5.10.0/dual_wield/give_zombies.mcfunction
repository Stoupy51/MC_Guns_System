
#> mgs:v5.10.0/dual_wield/give_zombies
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:dual_wield/give {right:"$(right)"}
#
# @args		right (string)
#

# The game only keeps the guns of its slots, each with its magazine: this one takes the place of the gun in hand.
execute store result score #pair_slot mgs.data store result storage mgs:temp pair_slot.slot int 1 run data get entity @s SelectedItemSlot
execute unless score #pair_slot mgs.data matches 1..3 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.hold_the_gun_to_replace_first","fallback":"Hold the gun to replace first.","color":"red"}]

$data modify storage mgs:temp pair_slot.weapon_id set value "$(right)"
data modify storage mgs:temp _dropmag_args set value {}
data modify storage mgs:temp _dropmag_args.bw set from entity B5-0-0-0-3 item.components."minecraft:custom_data".mgs.stats.base_weapon
function mgs:v5.10.0/shared/drops/mag_lookup
data modify storage mgs:temp pair_slot.magazine_id set from storage mgs:temp _dropmag_args.mag
function mgs:v5.10.0/zombies/wallbuys/give_to_slot with storage mgs:temp pair_slot
function mgs:v5.10.0/dual_wield/add_twin

