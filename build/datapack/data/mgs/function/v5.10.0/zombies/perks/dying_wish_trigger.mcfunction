
#> mgs:v5.10.0/zombies/perks/dying_wish_trigger
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/revive/on_down
#

# 60 s x uses.
scoreboard players add @s mgs.zb.dw_uses 1
scoreboard players operation @s mgs.zb.dw_cd = @s mgs.zb.dw_uses
scoreboard players operation @s mgs.zb.dw_cd *= #1200 mgs.data

# 9 s: full stamina, resistance V, one-shot melee, mobility.
scoreboard players set @s mgs.stam_seen 0
scoreboard players set @s mgs.zb.dw_timer 180
tag @s add mgs.dying_wish_active
effect give @s minecraft:resistance 10 4 true
effect give @s minecraft:fire_resistance 10 0 true
effect give @s minecraft:strength 10 4 true
effect give @s minecraft:speed 10 1 true
attribute @s minecraft:attack_damage modifier add mgs:dying_wish 200 add_value

title @s times 5 40 15
title @s title ["⚔"]
title @s subtitle [{"translate":"mgs.dying_wish_berserk","fallback":"DYING WISH: Berserk!","color":"dark_red"}]
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.5 1 0.5 0.3 80 force @a[distance=..32]
execute at @s run playsound minecraft:item.totem.use player @a[distance=..32] ~ ~ ~ 1 0.8
tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.zb.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"blue"}],[{"text":" ","color":"gray"}, {"translate":"mgs.refuses_to_die","fallback":"refuses to die!"}]]

