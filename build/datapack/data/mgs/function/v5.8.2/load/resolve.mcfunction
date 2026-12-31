
#> mgs:v5.8.2/load/resolve
#
# @within	#mgs:resolve
#			mgs:v5.8.2/dialog/close_then
#

# If correct version, load the datapack
execute if score #mgs.major load.status matches 5 if score #mgs.minor load.status matches 8 if score #mgs.patch load.status matches 2 run function mgs:v5.8.2/load/main

