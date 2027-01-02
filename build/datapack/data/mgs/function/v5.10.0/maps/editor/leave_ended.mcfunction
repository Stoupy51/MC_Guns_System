
#> mgs:v5.10.0/maps/editor/leave_ended
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/maps/editor/tick
#

scoreboard players set @s mgs.mp.map_edit 0
tag @s remove mgs.map_editor
clear @s
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.your_map_editor_session_ended_while_you_were_away_unsaved_change","fallback":"Your map editor session ended while you were away: unsaved changes are lost.","color":"red"}]

