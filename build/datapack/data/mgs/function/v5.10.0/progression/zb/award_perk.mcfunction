
#> mgs:v5.10.0/progression/zb/award_perk
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/perks/apply/juggernog
#			mgs:v5.10.0/zombies/perks/apply/speed_cola
#			mgs:v5.10.0/zombies/perks/apply/double_tap
#			mgs:v5.10.0/zombies/perks/apply/quick_revive
#			mgs:v5.10.0/zombies/perks/apply/mule_kick
#			mgs:v5.10.0/zombies/perks/apply/stamin_up
#			mgs:v5.10.0/zombies/perks/apply/phd_flopper
#			mgs:v5.10.0/zombies/perks/apply/deadshot
#			mgs:v5.10.0/zombies/perks/apply/timeslip
#			mgs:v5.10.0/zombies/perks/apply/electric_cherry
#			mgs:v5.10.0/zombies/perks/apply/tombstone
#			mgs:v5.10.0/zombies/perks/apply/whos_who
#			mgs:v5.10.0/zombies/perks/apply/dying_wish
#			mgs:v5.10.0/zombies/perks/apply/widows_wine
#

# Any perk acquired, bought or from a power-up
scoreboard players add @s mgs.zb.xp_total 5
scoreboard players add @s mgs.zb.xp_prog 5

# Observers of this award
scoreboard players add @s mgs.adv.zb.perks 1
function mgs:v5.10.0/progression/adv/zb/perks/check
function mgs:v5.10.0/progression/zb/settle

