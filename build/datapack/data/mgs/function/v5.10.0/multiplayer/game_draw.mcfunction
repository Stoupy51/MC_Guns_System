
#> mgs:v5.10.0/multiplayer/game_draw
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/time_up
#			mgs:v5.10.0/multiplayer/ffa_time_up
#			mgs:v5.10.0/multiplayer/gamemodes/demo/next_round
#

tellraw @a[scores={mgs.mp.in_game=1..}] ["","🤝 ",{"translate":"mgs.draw_2","fallback":"Draw!","color":"gold","bold":true}]
title @a[scores={mgs.mp.in_game=1..}] times 10 80 20
execute if data storage mgs:multiplayer game{gamemode:"ffa"} run title @a[scores={mgs.mp.in_game=1..}] subtitle {"translate":"mgs.nobody_leads","fallback":"Nobody leads","color":"gray"}
execute unless data storage mgs:multiplayer game{gamemode:"ffa"} run title @a[scores={mgs.mp.in_game=1..}] subtitle ["",{"score":{"name":"#red","objective":"mgs.mp.team"},"color":"red","bold":true},{"text":"  -  ","color":"gray"},{"score":{"name":"#blue","objective":"mgs.mp.team"},"color":"blue","bold":true}]
title @a[scores={mgs.mp.in_game=1..}] title {"translate":"mgs.draw","fallback":"DRAW","color":"yellow","bold":true}
function mgs:v5.10.0/multiplayer/request_end

