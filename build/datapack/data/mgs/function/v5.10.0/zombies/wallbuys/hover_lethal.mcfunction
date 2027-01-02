
#> mgs:v5.10.0/zombies/wallbuys/hover_lethal
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wallbuys/on_hover with storage mgs:temp _wb_weapon
#
# @args		weapon_id (unknown)
#

execute if score @s mgs.special.widows_wine matches 1 if items entity @s hotbar.7 *[custom_data~{mgs:{stats:{grenade_type:"web"}}}] run return run function mgs:v5.10.0/zombies/wallbuys/hover_refill
$execute if items entity @s hotbar.7 *[custom_data~{mgs:{$(weapon_id):true}}] run return run function mgs:v5.10.0/zombies/wallbuys/hover_refill
function mgs:v5.10.0/zombies/wallbuys/render_hover

