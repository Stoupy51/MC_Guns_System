
#> mgs:v5.10.0/multiplayer/gamemodes/zones/show_holder
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/dom/point_tick
#			mgs:v5.10.0/multiplayer/gamemodes/hp/tick [ at @s ]
#

execute if score @s mgs.mp.zone_holder = #zone_holder mgs.data run return 0
scoreboard players operation @s mgs.mp.zone_holder = #zone_holder mgs.data
execute if score @s mgs.mp.zone_holder matches 0 run function mgs:v5.10.0/multiplayer/gamemodes/zones/paint {color:"FFFFFF"}
execute if score @s mgs.mp.zone_holder matches 1 run function mgs:v5.10.0/multiplayer/gamemodes/zones/paint {color:"FF3B3B"}
execute if score @s mgs.mp.zone_holder matches 2 run function mgs:v5.10.0/multiplayer/gamemodes/zones/paint {color:"4A7DFF"}
execute if score @s mgs.mp.zone_holder matches 3 run function mgs:v5.10.0/multiplayer/gamemodes/zones/paint {color:"FFC23B"}

execute if data storage mgs:multiplayer game{gamemode:"dom"} run function mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar
execute if data storage mgs:multiplayer game{gamemode:"hp"} run function mgs:v5.10.0/multiplayer/gamemodes/hp/sidebar

