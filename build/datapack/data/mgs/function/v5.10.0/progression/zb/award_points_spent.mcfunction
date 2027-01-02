
#> mgs:v5.10.0/progression/zb/award_points_spent
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/xp/pay_spend
#

# One XP per POINTS_PER_XP spent, remainder carried
scoreboard players operation @s mgs.zb.xp_total += #xp_gain mgs.data
scoreboard players operation @s mgs.zb.xp_prog += #xp_gain mgs.data

# Observers of this award
scoreboard players operation @s mgs.adv.zb.spending += #xp_gain mgs.data
function mgs:v5.10.0/progression/adv/zb/spending/check
function mgs:v5.10.0/progression/zb/settle

