
#> mgs:v5.10.0/progression/mp/award_hp_capture
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/hp/captured_red [ as @a[tag=mgs.xp_earner] ]
#			mgs:v5.10.0/multiplayer/gamemodes/hp/captured_blue [ as @a[tag=mgs.xp_earner] ]
#

# First hold of a Hardpoint hill after it rotates
scoreboard players add @s mgs.mp.xp_total 20
scoreboard players add @s mgs.mp.xp_prog 20
scoreboard players add @s mgs.mp.xp_session 20

# Observers of this award
scoreboard players add @s mgs.adv.mp.objectives 1
function mgs:v5.10.0/progression/adv/mp/objectives/check
function mgs:v5.10.0/progression/mp/settle

scoreboard players add @s mgs.st.mp.captures 1

