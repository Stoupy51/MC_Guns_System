
#> mgs:v5.10.0/maps/editor/cleanup
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/save_exit
#			mgs:v5.10.0/maps/editor/exit
#

tag @s remove mgs.cs_abox

scoreboard players set @s mgs.mp.map_edit 0
tag @s remove mgs.map_editor

# The other editors keep the session, its markers and its loaded chunks.
execute unless entity @a[tag=mgs.map_editor] run kill @e[tag=mgs.map_element]
execute unless entity @a[tag=mgs.map_editor] run kill @e[tag=mgs.editor_display]
function mgs:v5.10.0/maps/editor/next_session

clear @s

