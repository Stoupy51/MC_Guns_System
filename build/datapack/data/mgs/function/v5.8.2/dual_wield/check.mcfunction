
#> mgs:v5.8.2/dual_wield/check
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.8.2/player/tick
#			mgs:v5.8.2/dialog/close_then
#

execute if data storage mgs:gun all.stats.dual_wield unless entity @s[tag=mgs.reloading] run return 0
item replace entity @s weapon.offhand with minecraft:air

