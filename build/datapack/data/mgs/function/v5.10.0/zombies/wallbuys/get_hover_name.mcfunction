
#> mgs:v5.10.0/zombies/wallbuys/get_hover_name
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/on_hover with storage mgs:temp _wb_hover
#
# @args		id (unknown)
#

$data modify storage mgs:temp _wb_weapon set from storage mgs:zombies wallbuy_data."$(id)"

