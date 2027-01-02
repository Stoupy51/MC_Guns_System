
#> mgs:v5.10.0/maps/editor/save_exit
#
# @within	mgs:v5.10.0/dialog/close_then
#			string in mgs:v5.10.0/maps/editor/map/enter
#			mgs:v5.10.0/maps/editor/process_element [ as @p[tag=mgs.ed_placer] ]
#

execute unless score @s mgs.mp.map_edit matches 1 run return fail

execute unless function mgs:v5.10.0/maps/editor/do_save run return fail

function mgs:v5.10.0/maps/editor/cleanup
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.map_saved_and_editor_closed","fallback":"Map saved and editor closed!","color":"green"}]

