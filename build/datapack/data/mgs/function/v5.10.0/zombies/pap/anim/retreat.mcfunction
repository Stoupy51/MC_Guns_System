
#> mgs:v5.10.0/zombies/pap/anim/retreat
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/anim/step
#

execute positioned ~ ~-2 ~ run particle smoke ~ ~0.5 ~ 0.2 0.2 0.2 0.05 2 force @a[distance=..48]
scoreboard players operation #pap_t mgs.data = @s mgs.pap_anim
scoreboard players operation #pap_t mgs.data %= #20 mgs.data
execute if score #pap_t mgs.data matches 5 as @n[tag=mgs.pap_weapon_display,distance=..2] at @s run tp @s ^ ^ ^-0.04
execute if score #pap_t mgs.data matches 0 run playsound mgs:zombies/pap/retreat_loop ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 0.5 1.0

