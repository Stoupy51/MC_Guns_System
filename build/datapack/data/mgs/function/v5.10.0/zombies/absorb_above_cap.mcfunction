
#> mgs:v5.10.0/zombies/absorb_above_cap
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/apply_zombie_hp
#

scoreboard players operation #zb_absorb mgs.data = @s mgs.zb.max_hp
scoreboard players remove #zb_absorb mgs.data 1024
execute unless score #zb_absorb mgs.data matches 1.. run return 0
execute store result storage mgs:temp _zb_absorb.val int 1 run scoreboard players get #zb_absorb mgs.data
function mgs:v5.10.0/zombies/apply_zombie_absorption with storage mgs:temp _zb_absorb

