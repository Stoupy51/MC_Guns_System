
#> mgs:v5.10.0/zombies/powerups/activate/bonfire_sale
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/admin/powerup
#			mgs:v5.10.0/zombies/powerups/dispatch_activate
#

scoreboard players set #pu_duration mgs.data 600
execute if entity @a[scores={mgs.zb.in_game=1,mgs.zb.passive=2}] run scoreboard players set #pu_duration mgs.data 900

bossbar remove mgs:pu_bonfire_sale
bossbar add mgs:pu_bonfire_sale ["",{"translate":"mgs.powerup.bonfire_sale","fallback":"","font":"mgs:powerups","color":"white","shadow_color":0},"  ",{"translate":"mgs.bonfire_sale","fallback":"Bonfire Sale","bold":true,"color":"gold"}]
execute store result bossbar mgs:pu_bonfire_sale max run scoreboard players get #pu_duration mgs.data
execute store result bossbar mgs:pu_bonfire_sale value run scoreboard players get #pu_duration mgs.data
bossbar set mgs:pu_bonfire_sale color yellow
bossbar set mgs:pu_bonfire_sale style progress
bossbar set mgs:pu_bonfire_sale players @a[scores={mgs.zb.in_game=1..}]
scoreboard players operation #zb_bonfire_sale_timer mgs.data = #pu_duration mgs.data
execute as @a[scores={mgs.zb.in_game=1..}] at @s run playsound mgs:zombies/powerups/bonfire_sale ambient @s ~ ~ ~ 0.7 1.0

