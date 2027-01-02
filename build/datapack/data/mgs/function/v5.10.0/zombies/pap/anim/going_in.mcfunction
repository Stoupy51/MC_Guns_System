
#> mgs:v5.10.0/zombies/pap/anim/going_in
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/anim/step
#

execute store result score #pap_t mgs.data run scoreboard players get @s mgs.pap_anim
scoreboard players operation #pap_t mgs.data %= #2 mgs.data
execute if score #pap_t mgs.data matches 0 positioned ~ ~-2 ~ run particle dust{color:[0.565,0.0,1.0],scale:1.5} ~ ~0.8 ~ 0.4 0.2 0.2 0 4 force @a[distance=..48]

