
#> mgs:v5.10.0/zombies/pap/anim/retreat_finish
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/anim/step
#

kill @e[tag=mgs.pap_weapon_display,distance=..2]
kill @e[type=minecraft:item_display,tag=mgs.pap_twin,distance=..2]

scoreboard players set @s mgs.pap_anim -1

scoreboard players operation #pap_mid mgs.data = @s mgs.zb.pap.id
execute as @a[scores={mgs.zb.pap_s=1..}] if score @s mgs.zb.pap_mid = #pap_mid mgs.data run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.the_weapon_was_lost","fallback":"The weapon was lost!","color":"red","bold":true}]
playsound mgs:zombies/pap/deny ambient @a[scores={mgs.zb.in_game=1..}] ~ ~ ~ 1.0 1.0
execute store result storage mgs:temp _pap_retreat.id int 1 run scoreboard players get @s mgs.zb.pap.id
function mgs:v5.10.0/zombies/pap/retreat_cleanup with storage mgs:temp _pap_retreat

