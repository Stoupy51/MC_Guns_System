
#> mgs:v5.8.2/maps/editor/next_session
#
# @within	mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/zombies/start
#			mgs:v5.8.2/multiplayer/start
#			mgs:v5.8.2/missions/start
#			mgs:v5.8.2/maps/editor/map/enter
#			mgs:v5.8.2/maps/editor/cleanup
#

execute if entity @a[scores={mgs.mp.map_edit=1}] run return 0
scoreboard players add #ed_session mgs.data 1
function mgs:v5.8.2/maps/editor/release_kept
execute if data storage mgs:temp map_edit.force run function mgs:v5.8.2/maps/editor/force_unload with storage mgs:temp map_edit.force
data remove storage mgs:temp map_edit

