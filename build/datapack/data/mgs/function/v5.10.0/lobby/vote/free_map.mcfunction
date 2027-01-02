
#> mgs:v5.10.0/lobby/vote/free_map
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/vote/free_maps
#			mgs:v5.10.0/lobby/vote/free_map
#

function mgs:v5.10.0/shared/maps/being_edited {map:"mgs:temp _lv_iter[0]"}
execute if score #being_edited mgs.data matches 0 run data modify storage mgs:temp _lv_maps append from storage mgs:temp _lv_iter[0]
execute if score #being_edited mgs.data matches 1 run data modify storage mgs:temp _lv_busy append from storage mgs:temp _lv_iter[0].name
data remove storage mgs:temp _lv_iter[0]
execute if data storage mgs:temp _lv_iter[0] run function mgs:v5.10.0/lobby/vote/free_map

