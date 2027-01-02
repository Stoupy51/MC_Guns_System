
#> mgs:v5.10.0/dual_wield/give_twin
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/dual_wield/draw with storage mgs:temp twin
#
# @args		model (unknown)
#			name (unknown)
#

$item replace entity @s weapon.offhand with minecraft:warped_fungus_on_a_stick[item_model="$(model)",item_name=$(name),max_stack_size=1,custom_data={mgs:{twin:true}}]

