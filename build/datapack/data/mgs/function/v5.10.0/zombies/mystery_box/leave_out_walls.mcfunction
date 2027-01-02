
#> mgs:v5.10.0/zombies/mystery_box/leave_out_walls
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/read_pool
#			mgs:v5.10.0/zombies/mystery_box/leave_out_walls
#

execute unless data storage mgs:temp _mb_map.wallbuys[0] run return 0

function mgs:v5.10.0/zombies/mystery_box/leave_out_gun with storage mgs:temp _mb_map.wallbuys[0]
data remove storage mgs:temp _mb_map.wallbuys[0]
function mgs:v5.10.0/zombies/mystery_box/leave_out_walls

