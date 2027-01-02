
#> mgs:v5.10.0/zombies/wunderfizz/move_tick
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/game_tick
#

scoreboard players remove #wf_move_timer mgs.data 1

# It grows once clients have seen it at size 0.
execute if score #wf_move_timer mgs.data matches 98 run data merge entity @n[type=minecraft:item_display,tag=mgs.wf_bear] {start_interpolation:0,interpolation_duration:6,transformation:{scale:[0.62f,0.62f,0.62f]}}

# Midpoint: model swap and interaction visibility.
execute if score #wf_move_timer mgs.data matches 55 run function mgs:v5.10.0/zombies/wunderfizz/do_relocate

execute if score #wf_move_timer mgs.data matches 48 as @e[tag=mgs.wf_bear] at @s run particle minecraft:smoke ~ ~ ~ 0.3 0.3 0.3 0.02 15 force @a[distance=..48]
execute if score #wf_move_timer mgs.data matches 48 run kill @e[tag=mgs.wf_bear]

execute if score #wf_move_timer mgs.data matches 0 run function mgs:v5.10.0/zombies/wunderfizz/move_land

