
#> mgs:v5.10.0/lobby/watch/multiplayer/join
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#			mgs:v5.10.0/players/mp_remove
#

execute if score @s mgs.mp.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.leave_your_current_game_first","fallback":"Leave your current game first!","color":"red"}]
execute if score @s mgs.zb.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.leave_your_current_game_first","fallback":"Leave your current game first!","color":"red"}]
execute if score @s mgs.mi.in_game matches 1 run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.leave_your_current_game_first","fallback":"Leave your current game first!","color":"red"}]
execute unless entity @a[scores={mgs.mp.in_game=1}] run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_multiplayer_game_to_watch","fallback":"No Multiplayer game to watch.","color":"yellow"}]
execute if data storage mgs:multiplayer game{state:"lobby"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_multiplayer_game_to_watch","fallback":"No Multiplayer game to watch.","color":"yellow"}]

execute unless entity @s[tag=mgs.watching] run function mgs:v5.10.0/lobby/watch/remember
scoreboard players set @s mgs.zb.in_game 0
scoreboard players set @s mgs.mi.in_game 0
scoreboard players set @s mgs.mp.in_game 2
scoreboard players set @s mgs.watch.id 0
scoreboard players set @s mgs.watch.follows 1
tag @s add mgs.watching
team join mgs.ffa @s
gamemode spectator @s
function mgs:v5.10.0/lobby/watch/power_up_bars

tellraw @a[scores={mgs.mp.in_game=1}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"selector":"@s"},[{"text":" ","color":"gray"}, {"translate":"mgs.is_watching_the_game","fallback":"is watching the game."}]]
tellraw @s ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.watching_multiplayer","fallback":"Watching Multiplayer  ","color":"green"},{"text":"","color":"aqua","click_event":{"action":"run_command","command":"/trigger mgs.player.config set 1664"},"hover_event":{"action":"show_text","value":"Fly where you want, or go back to a player"},"extra":["[🎥 ",{"translate":"mgs.free_camera_2","fallback":"Free camera"},"]"]},"  ",{"text":"","color":"aqua","click_event":{"action":"run_command","command":"/trigger mgs.player.config set 1660"},"hover_event":{"action":"show_text","value":"Go back to where you were"},"extra":["[🏠 ",{"translate":"mgs.stop","fallback":"Stop"},"]"]}]

