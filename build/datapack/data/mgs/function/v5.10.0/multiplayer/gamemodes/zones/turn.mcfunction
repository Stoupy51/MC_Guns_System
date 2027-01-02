
#> mgs:v5.10.0/multiplayer/gamemodes/zones/turn
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/preload_complete
#			mgs:v5.10.0/multiplayer/gamemodes/zones/turn 100t [ scheduled ]
#

execute unless entity @e[type=minecraft:text_display,tag=mgs.zone_dashes] run return 0
scoreboard players add #zone_turn mgs.data 1
scoreboard players operation #zone_turn mgs.data %= #4 mgs.data
execute store result storage mgs:temp _zone_turn.angle float 1.5707963267948966 run scoreboard players get #zone_turn mgs.data
execute as @e[type=minecraft:text_display,tag=mgs.zone_dashes] run function mgs:v5.10.0/multiplayer/gamemodes/zones/turn_to with storage mgs:temp _zone_turn
schedule function mgs:v5.10.0/multiplayer/gamemodes/zones/turn 100t

