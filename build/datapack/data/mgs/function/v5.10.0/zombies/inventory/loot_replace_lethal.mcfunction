
#> mgs:v5.10.0/zombies/inventory/loot_replace_lethal
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/inventory/give_lethal_type
#			mgs:v5.10.0/zombies/perks/apply/widows_wine
#			mgs:v5.10.0/zombies/perks/reapply/widows_wine
#			mgs:v5.10.0/zombies/save/restore_player
#

execute if score @s mgs.special.widows_wine matches 1 run return run loot replace entity @s hotbar.7 loot mgs:i/web_grenade
execute unless score @s mgs.zb.lethal_type matches 1..1 run loot replace entity @s hotbar.7 loot mgs:i/frag_grenade
execute if score @s mgs.zb.lethal_type matches 1 run loot replace entity @s hotbar.7 loot mgs:i/semtex

