
#> mgs:v5.10.0/zombies/perks/update_quick_revive
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/preload_complete
#			mgs:v5.10.0/zombies/game_tick
#

execute store result score #qr_players mgs.data if entity @a[scores={mgs.zb.in_game=1}]

execute if score #qr_players mgs.data matches ..1 run scoreboard players set @e[tag=mgs.pk_quick_revive] mgs.zb.perk.price 500
execute if score #qr_players mgs.data matches ..1 as @e[type=minecraft:item_display,tag=mgs.qr_display,tag=mgs.unpowered] run function mgs:v5.10.0/zombies/display/light

execute if score #qr_players mgs.data matches 2.. as @e[tag=mgs.pk_quick_revive] run scoreboard players operation @s mgs.zb.perk.price = @s mgs.zb.perk.base_price
execute if score #qr_players mgs.data matches 2.. unless score #zb_power mgs.data matches 1 as @e[type=minecraft:item_display,tag=mgs.qr_display,tag=!mgs.unpowered] run function mgs:v5.10.0/zombies/display/dim

