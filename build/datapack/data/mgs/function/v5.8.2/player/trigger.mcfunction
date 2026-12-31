
#> mgs:v5.8.2/player/trigger
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.8.2/player/tick
#			mgs:v5.8.2/dialog/close_then
#			mgs:v5.8.2/dual_wield/left_trigger
#

function mgs:v5.8.2/player/right_click

# pending_clicks goes negative once the button is released.
execute if score @s mgs.pending_clicks matches ..-1 run scoreboard players set @s mgs.held_click 0

# Only once a burst is complete or the player switched weapons.
execute if score @s mgs.pending_clicks matches ..-1 if score @s mgs.burst_count matches 1.. run function mgs:v5.8.2/player/reset_burst_if_complete

