
#> mgs:v5.10.0/dual_wield/take_left
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/dual_wield/left_trigger
#			mgs:v5.10.0/dual_wield/take_left_magazine
#			mgs:v5.10.0/actionbar/add_left_magazine
#

scoreboard players operation @s mgs.remaining_bullets >< @s mgs.left_bullets
scoreboard players operation @s mgs.reserve_ammo >< @s mgs.left_reserve
scoreboard players operation @s mgs.cooldown >< @s mgs.left_cooldown
scoreboard players operation @s mgs.pending_clicks >< @s mgs.left_pending
scoreboard players operation @s mgs.held_click >< @s mgs.left_held
scoreboard players operation @s mgs.burst_count >< @s mgs.left_burst
scoreboard players set #shot_hand mgs.data 2
scoreboard players set #reserve_due mgs.data 0

data modify storage mgs:gun right set from storage mgs:gun all
execute if data storage mgs:gun right.stats.dual_wield.stats run data modify storage mgs:gun all.stats set from storage mgs:gun right.stats.dual_wield.stats
execute if data storage mgs:gun right.stats.dual_wield.sounds run data modify storage mgs:gun all.sounds set from storage mgs:gun right.stats.dual_wield.sounds

