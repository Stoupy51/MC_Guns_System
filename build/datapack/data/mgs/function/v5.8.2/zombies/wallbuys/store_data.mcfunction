
#> mgs:v5.8.2/zombies/wallbuys/store_data
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/zombies/wallbuys/setup_iter with storage mgs:temp _wb_store
#
# @args		id (unknown)
#

$data modify storage mgs:zombies wallbuy_data."$(id)" set from storage mgs:temp _wb_store

