
#> mgs:v5.10.0/progression/zb/award_revive
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/whos_who/revive_complete [ as @a[tag=mgs.xp_earner] ]
#			mgs:v5.10.0/zombies/revive/revive_complete [ as @a[tag=mgs.xp_earner] ]
#

# Getting a teammate back on their feet
scoreboard players add @s mgs.zb.xp_total 10
scoreboard players add @s mgs.zb.xp_prog 10

# Observers of this award
scoreboard players add @s mgs.adv.zb.revives 1
function mgs:v5.10.0/progression/adv/zb/revives/check
function mgs:v5.10.0/progression/zb/settle

