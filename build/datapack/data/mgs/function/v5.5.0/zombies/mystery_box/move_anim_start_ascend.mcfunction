
#> mgs:v5.5.0/zombies/mystery_box/move_anim_start_ascend
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/zombies/mystery_box/move_anim_tick
#

# Smooth movement on the active chest (base and lid) and the bear only.
execute as @e[tag=mgs.mb_presence,tag=!mgs.mb_temp] run data merge entity @s {teleport_duration:5}
execute as @e[tag=mgs.mb_bear] run data merge entity @s {teleport_duration:5}
execute as @n[tag=mgs.mystery_box_active] at @s run playsound mgs:zombies/mystery_box/disappear ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 1.0 1.0

