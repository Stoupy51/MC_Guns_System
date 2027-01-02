
#> mgs:v5.10.0/zombies/powerups/activate/fire_sale
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/admin/powerup
#			mgs:v5.10.0/zombies/powerups/dispatch_activate
#

# An already running Fire Sale does not restart its song or temporary boxes.
scoreboard players set #fs_was_active mgs.data 0
execute if score #zb_fire_sale_timer mgs.data matches 1.. run scoreboard players set #fs_was_active mgs.data 1

# Saved only outside a Fire Sale, so the discount is never snapshotted.
execute if score #zb_fire_sale_timer mgs.data matches ..0 run scoreboard players operation #zb_fire_sale_saved mgs.data = #zb_mystery_box_price mgs.config

scoreboard players set #zb_mystery_box_price mgs.config 10
scoreboard players set #pu_duration mgs.data 600
execute if entity @a[scores={mgs.zb.in_game=1,mgs.zb.passive=2}] run scoreboard players set #pu_duration mgs.data 900

bossbar remove mgs:pu_fire_sale
bossbar add mgs:pu_fire_sale ["",{"translate":"mgs.powerup.fire_sale","fallback":"","font":"mgs:powerups","color":"white","shadow_color":0},"  ",{"translate":"mgs.fire_sale","fallback":"Fire Sale","bold":true,"color":"light_purple"}]
execute store result bossbar mgs:pu_fire_sale max run scoreboard players get #pu_duration mgs.data
execute store result bossbar mgs:pu_fire_sale value run scoreboard players get #pu_duration mgs.data
bossbar set mgs:pu_fire_sale color pink
bossbar set mgs:pu_fire_sale style progress
bossbar set mgs:pu_fire_sale players @a[scores={mgs.zb.in_game=1..}]
scoreboard players operation #zb_fire_sale_timer mgs.data = #pu_duration mgs.data

execute if score #fs_was_active mgs.data matches 0 run execute as @a[scores={mgs.zb.in_game=1..}] at @s run playsound mgs:zombies/powerups/fire_sale ambient @s ~ ~ ~ 0.7 1.0
execute if score #fs_was_active mgs.data matches 0 as @a[scores={mgs.zb.in_game=1..}] run playsound mgs:zombies/powerups/fire_sale_song ambient @s ~ ~ ~ 0.3 1.0
execute if score #fs_was_active mgs.data matches 0 run function mgs:v5.10.0/zombies/mystery_box/fire_sale_start

