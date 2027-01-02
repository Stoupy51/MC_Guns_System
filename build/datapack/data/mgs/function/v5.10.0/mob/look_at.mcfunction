
#> mgs:v5.10.0/mob/look_at
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/mob/look [ anchored eyes & positioned ^ ^ ^ & positioned ~ ~-0.5 ~ & as @e[tag=mgs.ticking,limit=1] ]
#			mgs:v5.10.0/mob/look [ anchored eyes & positioned ^ ^ ^ & as @e[tag=mgs.ticking,limit=1] ]
#			mgs:v5.10.0/mob/look
#

execute store result score #can_see mgs.data run function #bs.view:can_see_ata {with:{}}
execute if score #can_see mgs.data matches 1 anchored eyes run rotate @s facing ~ ~ ~
return run scoreboard players get #can_see mgs.data

