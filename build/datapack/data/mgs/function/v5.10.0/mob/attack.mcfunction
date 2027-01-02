
#> mgs:v5.10.0/mob/attack
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/mob/tick
#

scoreboard players operation #mob_part mgs.data = @s mgs.mob.part
execute store result score #can_see mgs.data as @e[tag=mgs.target,limit=1] at @s run function mgs:v5.10.0/mob/look
execute if score #can_see mgs.data matches 0 run return run function mgs:v5.10.0/mob/look_elsewhere

execute unless entity @s[tag=mgs.mob_engaged] run function mgs:v5.10.0/mob/engage
execute if score #mob_attacked mgs.data matches 1 run scoreboard players set @s mgs.mob.reaction 0
execute if score @s mgs.mob.reaction matches 1.. run return run scoreboard players remove @s mgs.mob.reaction 1

# Read last: the equipment of a mob costs its whole NBT.
function mgs:v5.10.0/mob/copy_gun_data
execute unless data storage mgs:gun all.stats run return 0

# Level 5 mobs have perfect aim.
execute unless entity @s[tag=mgs.mob_lv5] at @s run function mgs:v5.10.0/mob/apply_inaccuracy
execute at @s run function mgs:v5.10.0/mob/fire_weapon

