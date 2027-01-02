
#> mgs:v5.10.0/ammo/compute_reserve
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/switch/on_weapon_switch
#			mgs:v5.10.0/ammo/inventory/find
#			mgs:v5.10.0/dual_wield/take_right
#			mgs:zombies/bonus/max_ammo
#			mgs:v5.10.0/zombies/mystery_box/give_result
#			mgs:v5.10.0/zombies/pap/on_right_click
#			mgs:v5.10.0/zombies/pap/anim/collect_give [ as @p[tag=mgs.pap_owner] ]
#			mgs:v5.10.0/zombies/pap/upgrade_core
#			mgs:v5.10.0/zombies/wallbuys/on_right_click
#			mgs:v5.10.0/multiplayer/perks/scavenger_refill
#

execute if score #shot_hand mgs.data matches 2 run return run scoreboard players set #reserve_due mgs.data 1


execute unless data storage mgs:gun all.gun run return fail

# Grenades have no base_weapon.
execute unless data storage mgs:gun all.stats.base_weapon run return fail

scoreboard players set @s mgs.reserve_ammo 0

# Run as the ticking player.
function mgs:v5.10.0/ammo/reserve/scan with storage mgs:gun all.stats

execute if data storage mgs:gun all.stats.dual_wield run function mgs:v5.10.0/dual_wield/compute_reserve

