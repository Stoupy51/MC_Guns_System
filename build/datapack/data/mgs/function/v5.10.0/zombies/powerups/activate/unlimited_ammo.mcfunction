
#> mgs:v5.10.0/zombies/powerups/activate/unlimited_ammo
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/admin/powerup
#			mgs:v5.10.0/zombies/powerups/dispatch_activate
#

scoreboard players set #pu_duration mgs.data 600
execute if entity @a[scores={mgs.zb.in_game=1,mgs.zb.passive=2}] run scoreboard players set #pu_duration mgs.data 900

bossbar remove mgs:pu_unlimited_ammo
bossbar add mgs:pu_unlimited_ammo ["",{"translate":"mgs.powerup.unlimited_ammo","fallback":"","font":"mgs:powerups","color":"white","shadow_color":0},"  ",{"translate":"mgs.unlimited_ammo","fallback":"Unlimited Ammo","bold":true,"color":"green"}]
execute store result bossbar mgs:pu_unlimited_ammo max run scoreboard players get #pu_duration mgs.data
execute store result bossbar mgs:pu_unlimited_ammo value run scoreboard players get #pu_duration mgs.data
bossbar set mgs:pu_unlimited_ammo color green
bossbar set mgs:pu_unlimited_ammo style progress
bossbar set mgs:pu_unlimited_ammo players @a[scores={mgs.zb.in_game=1..}]
scoreboard players operation @a[scores={mgs.zb.in_game=1}] mgs.special.infinite_ammo = #pu_duration mgs.data
playsound minecraft:entity.player.levelup ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 1.0 1.0

