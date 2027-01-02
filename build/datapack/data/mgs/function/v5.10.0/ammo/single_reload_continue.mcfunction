
#> mgs:v5.10.0/ammo/single_reload_continue
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/ammo/end_reload
#

# Lets the player fire mid-reload.
execute if score @s mgs.pending_clicks matches 0.. run return fail
execute if score @s mgs.left_pending matches 0.. run return fail

# Full, or no matching ammo left: stop silently.
function mgs:v5.10.0/ammo/check_reload
execute unless score #can_reload mgs.data matches 2 run return fail

# Plays the reload sound and sets a fresh per-shell cooldown.
function mgs:v5.10.0/ammo/reload

