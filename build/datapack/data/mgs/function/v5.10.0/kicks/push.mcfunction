
#> mgs:v5.10.0/kicks/push
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/kicks/main
#

execute store result score $strength player_motion.api.launch run data get storage mgs:gun all.stats.push -1
execute if score @s mgs.special.deadshot matches 1 store result score $strength player_motion.api.launch run data get storage mgs:gun all.stats.push -0.65
execute rotated ~ 0 run function player_motion:api/launch_looking

