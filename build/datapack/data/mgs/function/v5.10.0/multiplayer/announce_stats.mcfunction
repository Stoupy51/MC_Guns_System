
#> mgs:v5.10.0/multiplayer/announce_stats
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/stop
#

execute if data storage mgs:multiplayer game{gamemode:"ffa"} run tellraw @a[scores={mgs.mp.in_game=1..}] ["","\n  ⚔  ",{"translate":"mgs.game_over","fallback":"GAME OVER","color":"gold","bold":true}]
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} run tellraw @a[scores={mgs.mp.in_game=1..}] ["","\n  ⚔  ",{"translate":"mgs.game_over","fallback":"GAME OVER","color":"gold","bold":true},"     ",["",{"score":{"name":"#red","objective":"mgs.mp.team"},"color":"red","bold":true},{"text":"  -  ","color":"gray"},{"score":{"name":"#blue","objective":"mgs.mp.team"},"color":"blue","bold":true}]]
tellraw @a[scores={mgs.mp.in_game=1..}] ["",{text:"#*+",font:"mgs:blanks"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.kills",fallback:"Kills",color:"gray"}]},{translate:"mgs.kills",fallback:"Kills",color:"gray"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.deaths",fallback:"Deaths",color:"gray"}]},{translate:"mgs.deaths",fallback:"Deaths",color:"gray"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"XP",color:"gray"}]},{text:"XP",color:"gray"}]
scoreboard players set #stat_rank mgs.data 0
tag @a[scores={mgs.mp.in_game=1}] add mgs.stat_cand
function mgs:v5.10.0/multiplayer/announce_stats_iter
tag @a remove mgs.stat_cand
tellraw @a[scores={mgs.mp.in_game=1..}] ""

