
#> mgs:v5.10.0/zombies/wallbuys/get_picture
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/on_hover with storage mgs:temp _wb_weapon
#
# @args		weapon_id (unknown)
#

$data modify storage mgs:temp _wb_picture set value {"translate":"mgs.picture.$(weapon_id)","fallback":"","font":"mgs:pictures","color":"white","shadow_color":[0,0,0,0]}

