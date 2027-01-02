
#> mgs:v5.10.0/lobby/watch/missions/invite
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/end_prep [ as @a ]
#			mgs:v5.10.0/lobby/missions/leave
#			mgs:v5.10.0/lobby/welcome
#

execute unless score @s mgs.mp.in_game matches 1 unless score @s mgs.zb.in_game matches 1 unless score @s mgs.mi.in_game matches 1 unless score @s mgs.mi.in_game matches 2 if entity @a[scores={mgs.mi.in_game=1}] unless data storage mgs:missions game{state:"lobby"} run tellraw @s ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.missions_in_progress_on","fallback":"Missions in progress on ","color":"gray"},{"storage":"mgs:missions","nbt":"game.map.name","interpret":true,"color":"gold"},"  ",{"text":"","color":"aqua","click_event":{"action":"run_command","command":"/trigger mgs.player.config set 1663"},"hover_event":{"action":"show_text","value":"Follow the game, without playing"},"extra":["[👁 ",{"translate":"mgs.watch","fallback":"Watch"},"]"]}]

