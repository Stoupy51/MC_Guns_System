
#> mgs:v5.10.0/multiplayer/custom/list_rows
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/marketplace/browse
#			mgs:v5.10.0/multiplayer/marketplace/browse_fav_only
#			mgs:v5.10.0/multiplayer/marketplace/browse_likes
#			mgs:v5.10.0/multiplayer/my_loadouts/browse
#			mgs:v5.10.0/multiplayer/my_loadouts/browse_fav_only
#

data modify storage mgs:temp _rows set value []
execute store result storage mgs:temp _target.pid int 1 run scoreboard players get @s mgs.mp.pid
data modify storage mgs:temp _iter set from storage mgs:multiplayer custom_loadouts
execute if data storage mgs:temp _iter[0] run function mgs:v5.10.0/multiplayer/custom/list_iter

