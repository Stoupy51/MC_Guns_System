
#> mgs:v5.10.0/lobby/watch/zombies/invite
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/end_prep [ as @a ]
#			mgs:v5.10.0/lobby/zombies/leave
#			mgs:v5.10.0/lobby/welcome
#

execute unless score @s mgs.mp.in_game matches 1 unless score @s mgs.zb.in_game matches 1 unless score @s mgs.mi.in_game matches 1 unless score @s mgs.zb.in_game matches 2 if entity @a[scores={mgs.zb.in_game=1}] unless data storage mgs:zombies game{state:"lobby"} run tellraw @s ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.zombies_in_progress_on","fallback":"Zombies in progress on ","color":"gray"},{"storage":"mgs:zombies","nbt":"game.map.name","interpret":true,"color":"gold"},"  ",{"text":"","color":"aqua","click_event":{"action":"run_command","command":"/trigger mgs.player.config set 1662"},"hover_event":{"action":"show_text","value":"Follow the game, without playing"},"extra":["[👁 ",{"translate":"mgs.watch","fallback":"Watch"},"]"]}]

