
#> mgs:v5.10.0/zombies/passive_ability_done
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/passive_ability_pick
#

data modify storage mgs:temp _zb_picks set value []
execute if score @s mgs.zb.passive matches 1 run data modify storage mgs:temp _zb_picks append value ["","💰 ",{"translate":"mgs.x1_2_points","fallback":"x1.2 Points","color":"gold"},"  "]
execute if score @s mgs.zb.passive matches 2 run data modify storage mgs:temp _zb_picks append value ["","⏱ ",{"translate":"mgs.x1_5_power_ups","fallback":"x1.5 Power-ups","color":"aqua"},"  "]
execute if score @s mgs.zb.ability matches 1 run data modify storage mgs:temp _zb_picks append value ["","🏃 ",{"translate":"mgs.coward","fallback":"Coward","color":"yellow"},"  "]
execute if score @s mgs.zb.ability matches 2 run data modify storage mgs:temp _zb_picks append value ["","🛡 ",{"translate":"mgs.guardian","fallback":"Guardian","color":"green"},"  "]
tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.your_picks","fallback":"Your picks:  ","color":"gray"},{"storage":"mgs:temp","nbt":"_zb_picks[]","interpret":true,"separator":""}]

