
#> mgs:v5.10.0/dual_wield/add_twin
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:dual_wield/pair
#			mgs:v5.10.0/dual_wield/give_zombies
#

function mgs:v5.10.0/utils/copy_gun_data
data modify storage mgs:gun all.stats.dual_wield set from storage mgs:temp twin_gun
item modify entity @s weapon.mainhand mgs:v5.10.0/update_stats

# A gun already in hand has its bullets in the scores.
execute if data storage mgs:gun all.stats{remaining_bullets:-1} run function mgs:v5.10.0/dual_wield/load_magazine

