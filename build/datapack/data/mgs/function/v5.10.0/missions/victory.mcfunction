
#> mgs:v5.10.0/missions/victory
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/missions/game_tick
#

function mgs:v5.10.0/stats/board/mi_game

# Mission kills from the totalKillCount delta.
execute as @a[scores={mgs.mi.in_game=1}] run scoreboard players operation @s mgs.mi.kills = @s mgs.mi.kill_total
execute as @a[scores={mgs.mi.in_game=1}] run scoreboard players operation @s mgs.mi.kills -= @s mgs.mi.kill_base

# Missions have no XP award to ride, so the challenge counters are fed here, where mi.kills is final.
execute as @a[scores={mgs.mi.in_game=1}] run scoreboard players add @s mgs.adv.mi.completed 1
execute as @a[scores={mgs.mi.in_game=1}] run function mgs:v5.10.0/progression/adv/mi/completed/check
execute as @a[scores={mgs.mi.in_game=1}] run scoreboard players operation @s mgs.adv.mi.kills += @s mgs.mi.kills
execute as @a[scores={mgs.mi.in_game=1}] run function mgs:v5.10.0/progression/adv/mi/kills/check
execute as @a[scores={mgs.mi.in_game=1,mgs.mi.deaths=0}] run advancement grant @s only mgs:challenges/mi/flawless

# Paid before the ranking, which shows it.
execute as @a[scores={mgs.mi.in_game=1}] run function mgs:v5.10.0/progression/mp/award_mission_complete

scoreboard players operation #mi_seconds mgs.data = #mi_timer mgs.data
scoreboard players operation #mi_seconds mgs.data /= #20 mgs.data

scoreboard players operation #mi_minutes mgs.data = #mi_seconds mgs.data
scoreboard players operation #mi_minutes mgs.data /= #60 mgs.data
scoreboard players operation #mi_tens mgs.data = #mi_seconds mgs.data
scoreboard players operation #mi_tens mgs.data %= #60 mgs.data
scoreboard players operation #mi_ones mgs.data = #mi_tens mgs.data
scoreboard players operation #mi_tens mgs.data /= #10 mgs.data
scoreboard players operation #mi_ones mgs.data %= #10 mgs.data

title @a[scores={mgs.mi.in_game=1..}] times 10 80 20
title @a[scores={mgs.mi.in_game=1..}] title {"translate":"mgs.mission_complete","fallback":"MISSION COMPLETE","color":"gold","bold":true}
title @a[scores={mgs.mi.in_game=1..}] subtitle {"translate":"mgs.all_enemies_eliminated","fallback":"All enemies eliminated!","color":"green"}

tellraw @a[scores={mgs.mi.in_game=1..}] ["","\n  🎯  ",{"translate":"mgs.mission_complete","fallback":"MISSION COMPLETE","color":"gold","bold":true},"     ⏱ ",[{"score":{"name":"#mi_minutes","objective":"mgs.data"},"color":"yellow"},":",{"score":{"name":"#mi_tens","objective":"mgs.data"}},{"score":{"name":"#mi_ones","objective":"mgs.data"}}],"     💀 ",{"score":{"name":"#mi_total_enemies","objective":"mgs.data"},"color":"red"}]
tellraw @a[scores={mgs.mi.in_game=1..}] ["",{text:"#*+",font:"mgs:blanks"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.kills",fallback:"Kills",color:"gray"}]},{translate:"mgs.kills",fallback:"Kills",color:"gray"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{translate:"mgs.deaths",fallback:"Deaths",color:"gray"}]},{translate:"mgs.deaths",fallback:"Deaths",color:"gray"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"XP",color:"gray"}]},{text:"XP",color:"gray"}]
scoreboard players set #stat_rank mgs.data 0
tag @a[scores={mgs.mi.in_game=1}] add mgs.stat_cand
function mgs:v5.10.0/missions/announce_stats_iter
tag @a remove mgs.stat_cand
tellraw @a[scores={mgs.mi.in_game=1..}] ""

# 15 s on the stats; only an "active" state ticks the game, so nothing runs meanwhile.
data modify storage mgs:missions game.state set value "ended"
schedule function mgs:v5.10.0/missions/stop 300t

