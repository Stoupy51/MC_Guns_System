
#> mgs:v5.10.0/maps/editor/name_to_title
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/summon_zb_object_iter [ as @n[tag=mgs.new_zb_marker] ]
#			mgs:v5.10.0/maps/editor/handle_zb_object [ as @n[tag=mgs.new_zb_marker] ]
#

execute if data entity @s data.name run data modify entity @s data.title set from entity @s data.name
data remove entity @s data.name

