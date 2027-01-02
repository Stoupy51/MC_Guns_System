
#> mgs:v5.10.0/zombies/pap/anim/trigger_retreat
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/anim/step
#

data merge entity @n[tag=mgs.pap_weapon_display,distance=..2] {Glowing:true}
data merge entity @n[type=minecraft:item_display,tag=mgs.pap_twin,distance=..2] {Glowing:true}

# The retreat runs at 1x even on Timeslip machines and its slides are 20 ticks apart, so the
# 20-tick interpolation that anim/start shortened comes back.
data modify entity @n[tag=mgs.pap_weapon_display,distance=..2] teleport_duration set value 20

execute positioned ~ ~-2 ~ run particle end_rod ~ ~1.0 ~ 0.5 0.3 0.5 0.1 20 force @a[distance=..48]
playsound mgs:zombies/pap/ready ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 1.0 1.0
scoreboard players operation #pap_mid mgs.data = @s mgs.zb.pap.id
execute as @a[scores={mgs.zb.pap_s=1..}] if score @s mgs.zb.pap_mid = #pap_mid mgs.data run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.weapon_upgraded_collect_it_before_it_retreats","fallback":"Weapon upgraded! Collect it before it retreats!","color":"aqua"}]

