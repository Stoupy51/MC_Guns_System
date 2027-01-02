
#> mgs:v5.10.0/weapon/left_click
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:enchantment/left_click
#

execute if score @s mgs.mb.hover >= #total_tick mgs.data if predicate mgs:v5.10.0/is_sneaking at @s at @n[type=interaction,tag=mgs.mystery_box_pos,distance=..7] run function mgs:v5.10.0/zombies/mystery_box/share_at_box


# A left click can land on the frame the weapon changes, so the main hand is checked again.
execute unless items entity @s weapon.mainhand *[custom_data~{mgs:{gun:true}}] run return 0

function mgs:v5.10.0/utils/copy_gun_data
execute if data storage mgs:gun all.stats.dual_wield run return run function mgs:v5.10.0/dual_wield/left_click

# Throwables and knives have no reload_time: ammo/reload would set a garbage cooldown and lock the item.
execute unless data storage mgs:gun all.stats.reload_time run return 0

# ammo/reload fails while reloading or full, so spamming is safe.
function mgs:v5.10.0/ammo/reload

