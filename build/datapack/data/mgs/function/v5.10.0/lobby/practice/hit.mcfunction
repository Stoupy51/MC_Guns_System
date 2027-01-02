
#> mgs:v5.10.0/lobby/practice/hit
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/raycast/apply_damage
#

scoreboard players operation #range_sum mgs.data += #damage mgs.data
execute as @p[tag=mgs.ticking,tag=mgs.practice] run function mgs:v5.10.0/lobby/practice/feedback

