
#> mgs:v5.10.0/zombies/powerups/activate/double_points
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/admin/powerup
#			mgs:v5.10.0/zombies/powerups/dispatch_activate
#

scoreboard players set #pu_duration mgs.data 600
execute if entity @a[scores={mgs.zb.in_game=1,mgs.zb.passive=2}] run scoreboard players set #pu_duration mgs.data 900

bossbar remove mgs:pu_double_points
bossbar add mgs:pu_double_points ["",{"translate":"mgs.powerup.double_points","fallback":"","font":"mgs:powerups","color":"white","shadow_color":0},"  ",{"translate":"mgs.double_points","fallback":"Double Points","bold":true,"color":"yellow"}]
execute store result bossbar mgs:pu_double_points max run scoreboard players get #pu_duration mgs.data
execute store result bossbar mgs:pu_double_points value run scoreboard players get #pu_duration mgs.data
bossbar set mgs:pu_double_points color yellow
bossbar set mgs:pu_double_points style progress
bossbar set mgs:pu_double_points players @a[scores={mgs.zb.in_game=1..}]
scoreboard players operation @a[scores={mgs.zb.in_game=1}] mgs.special.double_points = #pu_duration mgs.data
execute as @a[scores={mgs.zb.in_game=1..}] at @s run playsound mgs:zombies/powerups/double_points ambient @s ~ ~ ~ 1.0 1.0

