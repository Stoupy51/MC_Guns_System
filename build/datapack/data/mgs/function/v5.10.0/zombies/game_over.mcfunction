
#> mgs:v5.10.0/zombies/game_over
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/game_tick
#

data modify storage mgs:zombies game.state set value "ended"

# The roster snapshot lets a fast restart work after the auto-stop clears in_game 15 s later (see zombies/restart).
tag @a remove mgs.zb_last_roster
tag @a[scores={mgs.zb.in_game=1}] add mgs.zb_last_roster

# Their bodies stay on the floor until the stop, but nobody will revive them.
scoreboard players add @a[scores={mgs.zb.in_game=1,mgs.zb.downed=1}] mgs.st.zb.deaths 1

title @a[scores={mgs.zb.in_game=1..}] times 10 80 20
execute store result score #final_round mgs.data run data get storage mgs:zombies game.round
title @a[scores={mgs.zb.in_game=1..}] subtitle [{"translate":"mgs.round_2","fallback":"Round ","color":"gray"},{"score":{"name":"#final_round","objective":"mgs.data"},"color":"white","bold":true}]
title @a[scores={mgs.zb.in_game=1..}] title {"translate":"mgs.game_over","fallback":"GAME OVER","color":"red","bold":true}
title @a[scores={mgs.zb.in_game=1..}] actionbar ""

# Paid here so the line below can show the amount.
function mgs:v5.10.0/zombies/xp/on_game_over
tellraw @a[scores={mgs.zb.in_game=1..}] ["","\n  🧟  ",{"translate":"mgs.game_over","fallback":"GAME OVER","color":"red","bold":true},"     ",{"translate":"mgs.round_2","fallback":"Round ","color":"gray"},{"score":{"name":"#final_round","objective":"mgs.data"},"color":"white","bold":true},"   ",[" ",{"text":"+","color":"gold"},{"score":{"name":"#xp_gain","objective":"mgs.data"},"color":"gold"},{"text":" XP","color":"gold"}]]
tellraw @a[scores={mgs.zb.in_game=1..}] ["",{text:"#*+",font:"mgs:blanks"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.kills",fallback:"Kills",color:"gray"}]},{translate:"mgs.kills",fallback:"Kills",color:"gray"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.downs",fallback:"Downs",color:"gray"}]},{translate:"mgs.downs",fallback:"Downs",color:"gray"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.points_2",fallback:"Points",color:"gray"}]},{translate:"mgs.points_2",fallback:"Points",color:"gray"}]
scoreboard players set #stat_rank mgs.data 0
tag @a[scores={mgs.zb.in_game=1}] add mgs.stat_cand
function mgs:v5.10.0/zombies/announce_stats_iter
tag @a remove mgs.stat_cand
tellraw @a[scores={mgs.zb.in_game=1..}] ""

function #mgs:zombies/on_game_end

stopsound @a[scores={mgs.zb.in_game=1..}]
execute as @a[scores={mgs.zb.in_game=1..}] at @s run playsound mgs:zombies/game_over ambient @s ~ ~ ~ 0.3 1.0

# suggest_command only runs at permission level 2, so the restart is operator-only.
tellraw @a[scores={mgs.zb.in_game=1..}] ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "]," ",[{"text": "[", "color": "green", "click_event": {"action": "suggest_command", "command": "/function mgs:v5.10.0/zombies/restart"}, "hover_event": {"action": "show_text", "value": "Restart with the same map, variant and players (operators only)"}}, "\u27f2 Fast Restart", "]"]]

schedule function mgs:v5.10.0/zombies/stop 300t

