
#> mgs:v5.10.0/zombies/pap/store_data
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/setup_iter with storage mgs:temp _pap_store
#
# @args		id (unknown)
#

$data modify storage mgs:zombies pap_data."$(id)" set from storage mgs:temp _pap_store

