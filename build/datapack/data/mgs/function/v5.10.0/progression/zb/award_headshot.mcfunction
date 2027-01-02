
#> mgs:v5.10.0/progression/zb/award_headshot
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/xp/on_kill
#

# Added ON TOP of kill; raycast kills only, which is the only path that knows
scoreboard players add @s mgs.zb.xp_total 2
scoreboard players add @s mgs.zb.xp_prog 2

# Observers of this award
scoreboard players add @s mgs.adv.zb.headshots 1
function mgs:v5.10.0/progression/adv/zb/headshots/check
function mgs:v5.10.0/progression/zb/settle

