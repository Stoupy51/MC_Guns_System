
#> mgs:v5.10.0/shared/enter_map_run
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/enter_map with storage mgs:temp _enter
#
# @args		dimension (string)
#			fn (string)
#

$execute in $(dimension) run function $(fn)

