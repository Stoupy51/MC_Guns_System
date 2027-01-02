
#> mgs:v5.10.0/dual_wield/right_click
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#

scoreboard players set @s mgs.held_click 0
scoreboard players set @s mgs.pending_clicks 1
execute if data storage mgs:gun all.stats{fire_mode:"semi"} run return 0
execute if data storage mgs:gun all.stats{fire_mode:"pump"} run return 0

# The client repeats a held click every 4 ticks: these keep firing until the next one.
scoreboard players set @s mgs.pending_clicks 5

# Two automatic guns fire together.
execute unless data storage mgs:gun all.stats{fire_mode:"auto"} run return 0
execute if data storage mgs:gun all.stats.dual_wield.stats unless data storage mgs:gun all.stats.dual_wield.stats{fire_mode:"auto"} run return 0
scoreboard players set @s mgs.held_click 1
scoreboard players set @s mgs.left_held 1
scoreboard players set @s mgs.left_pending 5

