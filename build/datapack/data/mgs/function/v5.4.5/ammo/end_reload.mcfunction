
#> mgs:v5.4.5/ammo/end_reload
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.4.5/player/tick
#			mgs:v5.4.5/dialog/close_then
#

# The reload is complete: consume magazines now.
function mgs:v5.4.5/ammo/fill_magazine
execute if data storage mgs:gun all.stats.dual_wield run function mgs:v5.4.5/dual_wield/fill_magazine

execute if data storage mgs:gun all.gun run function mgs:v5.4.5/ammo/modify_lore {slot:"weapon.mainhand"}

# The action bar trades the gauge for the bullets at once.
tag @s remove mgs.reloading
scoreboard players set @s mgs.ab_force 1

# Next shell unless full, out of ammo, or firing.
execute if data storage mgs:gun all.stats.single_reload run return run function mgs:v5.4.5/ammo/single_reload_continue
execute if data storage mgs:gun all.stats.dual_wield.stats.single_reload run function mgs:v5.4.5/ammo/single_reload_continue

