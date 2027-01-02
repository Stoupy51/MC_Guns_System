
#> mgs:v5.10.0/mob/become_target
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/mob/tick
#			mgs:v5.10.0/mob/tick [ as @p[distance=..64,gamemode=!spectator] ]
#

tag @s add mgs.target
scoreboard players set #mob_has_target mgs.data 1

