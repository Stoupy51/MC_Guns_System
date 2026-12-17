
#> mgs:v5.4.5/utils/update_model
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/zoom/remove with storage mgs:input with
#			mgs:v5.4.5/zoom/set with storage mgs:input with
#
# @args		item_model (string)
#

$item modify entity @s weapon.mainhand {"type": "minecraft:set_components","components": {"minecraft:item_model": "$(item_model)"}}

