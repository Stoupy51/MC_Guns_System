
#> mgs:v5.10.0/shared/maps/select_iter
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/maps/select_iter
#			mgs:v5.10.0/zombies/map_select
#			mgs:v5.10.0/multiplayer/map_select
#			mgs:v5.10.0/missions/map_select
#

execute unless data storage mgs:temp _map_iter[0] run return fail

data modify storage mgs:temp _map_entry set from storage mgs:temp _map_iter[0]
data modify storage mgs:temp _map_entry.mode set from storage mgs:temp _map_select_mode
data modify storage mgs:temp _map_entry.color set value "green"
function mgs:v5.10.0/shared/maps/being_edited {map:"mgs:temp _map_iter[0]"}
execute if score #being_edited mgs.data matches 1 run data modify storage mgs:temp _map_entry merge value {color:"gray",description:"Open in the map editor: no game starts here until its editors leave"}

function mgs:v5.10.0/shared/maps/select_entry with storage mgs:temp _map_entry
data remove storage mgs:temp _map_entry

data remove storage mgs:temp _map_iter[0]
scoreboard players add #map_idx mgs.data 1
execute if data storage mgs:temp _map_iter[0] run function mgs:v5.10.0/shared/maps/select_iter

