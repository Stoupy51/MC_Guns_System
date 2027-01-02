
#> mgs:v5.10.0/progression/zb/award_mystery_box
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/collect
#

# Collecting a weapon off the box
scoreboard players add @s mgs.zb.xp_total 3
scoreboard players add @s mgs.zb.xp_prog 3

# Observers of this award
scoreboard players add @s mgs.adv.zb.box 1
function mgs:v5.10.0/progression/adv/zb/box/check
function mgs:v5.10.0/progression/zb/settle

