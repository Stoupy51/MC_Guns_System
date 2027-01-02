
#> mgs:v5.10.0/mob/look
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/mob/attack [ as @e[tag=mgs.target,limit=1] & at @s ]
#

execute if score #mob_part mgs.data matches 0 anchored eyes positioned ^ ^ ^ positioned ~ ~-0.5 ~ as @e[tag=mgs.ticking,limit=1] run return run function mgs:v5.10.0/mob/look_at
execute if score #mob_part mgs.data matches 1 anchored eyes positioned ^ ^ ^ as @e[tag=mgs.ticking,limit=1] run return run function mgs:v5.10.0/mob/look_at
return run execute as @e[tag=mgs.ticking,limit=1] run function mgs:v5.10.0/mob/look_at

