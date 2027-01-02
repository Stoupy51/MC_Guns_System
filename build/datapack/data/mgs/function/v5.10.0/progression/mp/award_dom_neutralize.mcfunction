
#> mgs:v5.10.0/progression/mp/award_dom_neutralize
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/dom/neutralize_red [ as @a[tag=mgs.xp_earner] ]
#			mgs:v5.10.0/multiplayer/gamemodes/dom/neutralize_blue [ as @a[tag=mgs.xp_earner] ]
#

# Domination zone dragged back to neutral, the halfway state
scoreboard players add @s mgs.mp.xp_total 5
scoreboard players add @s mgs.mp.xp_prog 5
scoreboard players add @s mgs.mp.xp_session 5
function mgs:v5.10.0/progression/mp/settle

