
#> mgs:v5.9.1/zombies/display/await_power
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/zombies/pap/setup_iter with storage mgs:temp _pap_disp [ as @e[type=minecraft:item_display,tag=...] ]
#			mgs:v5.9.1/zombies/perks/setup_iter with storage mgs:temp _pk_disp [ as @e[type=minecraft:item_display,tag=...] ]
#
# @args		item_model (unknown)
#			unlit_model (unknown)
#

$data modify entity @s item.components."minecraft:custom_data".mgs set value {lit_model:"$(item_model)",unlit_model:"$(unlit_model)"}
function mgs:v5.9.1/zombies/display/dim

