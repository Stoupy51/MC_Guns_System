
#> mgs:v5.10.0/zombies/perks/store_data_name
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/perks/setup_iter with storage mgs:temp _pk_store
#
# @args		id (unknown)
#

$data modify storage mgs:zombies perk_data."$(id)".name set from storage mgs:temp _pk_store.name

