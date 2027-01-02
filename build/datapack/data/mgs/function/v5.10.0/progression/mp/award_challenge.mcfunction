
#> mgs:v5.10.0/progression/mp/award_challenge
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/progression/adv/reward_mp
#

# Any challenge unlocked; the tier's payout arrives in #xp_gain
scoreboard players operation @s mgs.mp.xp_total += #xp_gain mgs.data
scoreboard players operation @s mgs.mp.xp_prog += #xp_gain mgs.data
scoreboard players operation @s mgs.mp.xp_session += #xp_gain mgs.data
function mgs:v5.10.0/progression/mp/settle

