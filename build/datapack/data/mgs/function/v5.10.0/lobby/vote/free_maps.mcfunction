
#> mgs:v5.10.0/lobby/vote/free_maps
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/vote/collect_maps {mode:"$(mode)"}
#			mgs:v5.10.0/lobby/multiplayer/collect_options {mode:"multiplayer"}
#
# @args		mode (string)
#

$data modify storage mgs:temp _lv_maps set from storage mgs:maps $(mode)
data modify storage mgs:temp _lv_busy set value []
execute unless entity @a[tag=mgs.map_editor] run return 0

data modify storage mgs:temp _lv_iter set from storage mgs:temp _lv_maps
data modify storage mgs:temp _lv_maps set value []
execute if data storage mgs:temp _lv_iter[0] run function mgs:v5.10.0/lobby/vote/free_map

