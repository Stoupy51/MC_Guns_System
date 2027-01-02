
#> mgs:v5.10.0/zombies/powerups/activate/insta_kill
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/admin/powerup
#			mgs:v5.10.0/zombies/powerups/dispatch_activate
#

scoreboard players set #pu_duration mgs.data 600
execute if entity @a[scores={mgs.zb.in_game=1,mgs.zb.passive=2}] run scoreboard players set #pu_duration mgs.data 900

bossbar remove mgs:pu_insta_kill
bossbar add mgs:pu_insta_kill ["",{"translate":"mgs.powerup.insta_kill","fallback":"","font":"mgs:powerups","color":"white","shadow_color":0},"  ",{"translate":"mgs.insta_kill","fallback":"Insta Kill","bold":true,"color":"red"}]
execute store result bossbar mgs:pu_insta_kill max run scoreboard players get #pu_duration mgs.data
execute store result bossbar mgs:pu_insta_kill value run scoreboard players get #pu_duration mgs.data
bossbar set mgs:pu_insta_kill color red
bossbar set mgs:pu_insta_kill style progress
bossbar set mgs:pu_insta_kill players @a[scores={mgs.zb.in_game=1..}]
scoreboard players operation @a[scores={mgs.zb.in_game=1}] mgs.special.instant_kill = #pu_duration mgs.data
execute as @a[scores={mgs.zb.in_game=1..}] at @s run playsound mgs:zombies/powerups/insta_kill ambient @s ~ ~ ~ 1.0 1.0

