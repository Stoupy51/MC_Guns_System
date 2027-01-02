
#> mgs:v5.10.0/zombies/wallbuys/store_data
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/setup_iter with storage mgs:temp _wb_store
#
# @args		id (unknown)
#

$data modify storage mgs:zombies wallbuy_data."$(id)" set from storage mgs:temp _wb_store

