
#> mgs:v5.10.0/zombies/mystery_box/move_anim_leave_step
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/mystery_box/move_anim_tick
#

execute if score #mb_move_timer mgs.data matches 310..350 as @e[tag=mgs.mb_bear] at @s run function mgs:v5.10.0/zombies/mystery_box/rise_slow
execute if score #mb_move_timer mgs.data matches 270..309 as @e[tag=mgs.mb_bear] at @s run function mgs:v5.10.0/zombies/mystery_box/rise_fast
execute if score #mb_move_timer mgs.data matches 269 run kill @e[tag=mgs.mb_bear]

function mgs:v5.10.0/zombies/mystery_box/fly

# Under the box as it shoots up.
execute if score #mb_move_timer mgs.data matches ..212 as @n[tag=mgs.mystery_box_active] at @s positioned ~ ~-0.9 ~ run particle minecraft:large_smoke ~ ~ ~ 0.3 0.5 0.3 0.02 2 force @a[distance=..48]

