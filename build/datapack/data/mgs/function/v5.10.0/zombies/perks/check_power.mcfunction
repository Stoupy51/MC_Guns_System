
#> mgs:v5.10.0/zombies/perks/check_power
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/perks/on_right_click
#			mgs:v5.10.0/zombies/perks/on_hover
#

scoreboard players set #pk_off mgs.data 0
execute if score @n[tag=bs.interaction.target] mgs.zb.perk.power matches 1 unless score #zb_power mgs.data matches 1 run scoreboard players set #pk_off mgs.data 1
execute if score #qr_players mgs.data matches ..1 if entity @n[tag=bs.interaction.target,tag=mgs.pk_quick_revive] run scoreboard players set #pk_off mgs.data 0

