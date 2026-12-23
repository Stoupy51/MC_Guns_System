
#> mgs:v5.4.5/progression/give_back_vanilla
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/progression/tick_player
#

execute store result storage mgs:temp _xp.level int 1 run scoreboard players get @s mgs.vanilla.level
execute store result storage mgs:temp _xp.points int 1 run scoreboard players get @s mgs.vanilla.points
function mgs:v5.4.5/progression/set_vanilla with storage mgs:temp _xp
scoreboard players reset @s mgs.vanilla.level

