
#> mgs:v5.4.5/weapon/left_click
#
# @within	mgs:v5.4.5/dialog/close_then
#			enchantment mgs:left_click
#

# A left click can land on the frame the weapon changes, so the main hand is checked again.
execute unless items entity @s weapon.mainhand *[custom_data~{mgs:{gun:true}}] run return 0

function mgs:v5.4.5/utils/copy_gun_data
execute if data storage mgs:gun all.stats.dual_wield run return run scoreboard players set @s mgs.left_click 1

# Throwables and knives have no reload_time: ammo/reload would set a garbage cooldown and lock the item.
execute unless data storage mgs:gun all.stats.reload_time run return 0

# ammo/reload fails while reloading or full, so spamming is safe.
function mgs:v5.4.5/ammo/reload

