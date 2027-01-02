
#> mgs:v5.10.0/utils/update_model
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zoom/remove with storage mgs:input with
#			mgs:v5.10.0/zoom/set with storage mgs:input with
#
# @args		item_model (string)
#

$item modify entity @s weapon.mainhand {"type": "minecraft:set_components","components": {"minecraft:item_model": "$(item_model)"}}

