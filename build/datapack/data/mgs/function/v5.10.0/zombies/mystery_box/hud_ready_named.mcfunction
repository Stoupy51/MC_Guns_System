
#> mgs:v5.10.0/zombies/mystery_box/hud_ready_named
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/hover_at_box with storage mgs:temp _mb_hover
#
# @args		base_weapon (string)
#

$data modify storage smithed.actionbar:input message set value {json:["🎲  ",{"translate":"mgs.pick_up","fallback":"Pick up  ","color":"green"},{"translate":"mgs.picture.$(base_weapon)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]},"  ",{"storage":"mgs:temp","nbt":"_mb_hover_name","interpret":true,"color":"light_purple"}],priority:"conditional",freeze:5}
function #smithed.actionbar:message

