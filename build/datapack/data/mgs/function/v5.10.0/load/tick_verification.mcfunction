
#> mgs:v5.10.0/load/tick_verification
#
# @within	#minecraft:tick
#			mgs:v5.10.0/dialog/close_then
#

execute if score #mgs.major load.status matches 5 if score #mgs.minor load.status matches 10 if score #mgs.patch load.status matches 0 run function mgs:v5.10.0/tick

