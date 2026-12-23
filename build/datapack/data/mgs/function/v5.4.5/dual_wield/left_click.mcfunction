
#> mgs:v5.4.5/dual_wield/left_click
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.4.5/player/tick
#			mgs:v5.4.5/dialog/close_then
#

scoreboard players set @s mgs.left_click 0
execute unless data storage mgs:gun all.stats.dual_wield run return fail
execute if entity @s[tag=mgs.reloading] run return fail
execute if score @s mgs.left_cooldown > #total_tick mgs.data run return fail

# A right click on a cooldown of its own. The one of a reload, started by an empty magazine, stands for both guns.
scoreboard players operation #right_cooldown mgs.data = @s mgs.cooldown
scoreboard players operation @s mgs.cooldown = #total_tick mgs.data
scoreboard players set @s mgs.held_click 0
scoreboard players set @s mgs.pending_clicks 1
scoreboard players set @s mgs.left_next 1
scoreboard players set @s mgs.ab_force 1
function mgs:v5.4.5/player/right_click
execute if entity @s[tag=mgs.reloading] run return 0
scoreboard players operation @s mgs.left_cooldown = @s mgs.cooldown
scoreboard players operation @s mgs.cooldown = #right_cooldown mgs.data

