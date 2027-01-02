
#> mgs:v5.10.0/zombies/mystery_box/read_pool
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/build_pool
#			mgs:v5.10.0/zombies/mystery_box/pool/edit_global
#			mgs:v5.10.0/zombies/mystery_box/pool/edit_map
#

data modify storage mgs:temp _mb_src set from storage mgs:zombies mystery_box_default_pool
data modify storage mgs:temp _mb_src set from storage mgs:config zombies.mystery_box_pool
function mgs:v5.10.0/zombies/mystery_box/leave_out_walls
data modify storage mgs:temp _mb_src set from storage mgs:temp _mb_map.mystery_box_pool
data remove storage mgs:temp _mb_map

