
#> mgs:v5.4.5/dual_wield/right_click
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.4.5/player/tick
#			mgs:v5.4.5/dialog/close_then
#

scoreboard players set @s mgs.held_click 0
scoreboard players set @s mgs.pending_clicks 1
execute if data storage mgs:gun all.stats{fire_mode:"semi"} run return run scoreboard players set @s mgs.left_next 0
execute if data storage mgs:gun all.stats{fire_mode:"pump"} run return run scoreboard players set @s mgs.left_next 0

# The client repeats a held click every 4 ticks: these keep firing until the next one.
scoreboard players set @s mgs.pending_clicks 5

