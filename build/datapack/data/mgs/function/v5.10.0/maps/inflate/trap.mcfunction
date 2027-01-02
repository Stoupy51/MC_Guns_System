
#> mgs:v5.10.0/maps/inflate/trap
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/inflate
#			mgs:v5.10.0/maps/inflate/trap
#

data modify storage mgs:temp _inf set from storage mgs:temp _inf_src[0]
function mgs:v5.10.0/maps/inflate/trap_fields
data modify storage mgs:temp _inf_map.traps append from storage mgs:temp _inf
data remove storage mgs:temp _inf_src[0]
execute if data storage mgs:temp _inf_src[0] run function mgs:v5.10.0/maps/inflate/trap

