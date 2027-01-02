
#> mgs:v5.10.0/zombies/revive/show_reviver_bar
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/whos_who/owner_tick [ at @s ]
#			mgs:v5.10.0/zombies/revive/downed_tick [ at @s ]
#

# revive_complete runs as the downed player and cannot select the revivers.
tag @s add mgs.zb_reviver

execute if entity @s[tag=mgs.perk.quick_revive] run function mgs:v5.10.0/zombies/revive/show_reviver_bar_quick
execute unless entity @s[tag=mgs.perk.quick_revive] run function mgs:v5.10.0/zombies/revive/show_reviver_bar_normal

