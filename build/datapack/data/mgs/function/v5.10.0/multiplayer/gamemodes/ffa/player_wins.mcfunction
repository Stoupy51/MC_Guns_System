
#> mgs:v5.10.0/multiplayer/gamemodes/ffa/player_wins
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/ffa_time_up [ as @a[scores={mgs.mp.in_game=1}] ]
#			mgs:v5.10.0/multiplayer/gamemodes/ffa/on_kill
#

# FFA has no team score for multiplayer/stop to read, so the winner is marked here.
tag @s add mgs.xp_winner

tellraw @a[scores={mgs.mp.in_game=1..}] ["","🏆 ",["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"gold","bold":true}]," ",{"translate":"mgs.wins","fallback":"wins!","color":"gold","bold":true}]
title @a[scores={mgs.mp.in_game=1..}] times 10 80 20
title @a[scores={mgs.mp.in_game=2}] title "🏆"
title @a[scores={mgs.mp.in_game=1..}] subtitle ["",["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s","color":"gold"}],"   ",{"score":{"name":"@s","objective":"mgs.mp.kills"},"color":"green"},[{"text":" ","color":"gray"}, {"translate":"mgs.kills_3","fallback":"kills"}]]
title @a[scores={mgs.mp.in_game=1},tag=!mgs.xp_winner] title {"translate":"mgs.defeat","fallback":"DEFEAT","color":"red","bold":true}
title @s title {"translate":"mgs.victory","fallback":"VICTORY","color":"gold","bold":true}

function mgs:v5.10.0/multiplayer/request_end

