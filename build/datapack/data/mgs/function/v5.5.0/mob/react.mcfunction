
#> mgs:v5.5.0/mob/react
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/mob/tick
#

scoreboard players remove @s mgs.mob.reaction 1
tag @e[tag=mgs.target,limit=1] remove mgs.target

