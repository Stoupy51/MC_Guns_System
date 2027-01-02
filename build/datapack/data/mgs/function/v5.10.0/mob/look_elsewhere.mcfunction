
#> mgs:v5.10.0/mob/look_elsewhere
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/mob/attack
#

scoreboard players add @s mgs.mob.part 1
execute if score @s mgs.mob.part matches ..2 run return 0

scoreboard players set @s mgs.mob.part 0
tag @s remove mgs.mob_engaged

