
#> mgs:v5.10.0/multiplayer/team_wins
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/check_team_win {team:"Red"}
#			mgs:v5.10.0/multiplayer/check_team_win {team:"Blue"}
#			mgs:v5.10.0/multiplayer/time_up {team:"Red"}
#			mgs:v5.10.0/multiplayer/time_up {team:"Blue"}
#			mgs:v5.10.0/multiplayer/gamemodes/snd/next_round {team:"Red"}
#			mgs:v5.10.0/multiplayer/gamemodes/snd/next_round {team:"Blue"}
#			mgs:v5.10.0/multiplayer/gamemodes/demo/next_round {team:"Red"}
#			mgs:v5.10.0/multiplayer/gamemodes/demo/next_round {team:"Blue"}
#
# @args		team (string)
#

$tellraw @a[scores={mgs.mp.in_game=1..}] ["","🏆 ",{"text":"$(team) Team Wins!","color":"gold","bold":true}]
title @a[scores={mgs.mp.in_game=1..}] times 10 80 20
title @a[scores={mgs.mp.in_game=1..}] subtitle ["",{"score":{"name":"#red","objective":"mgs.mp.team"},"color":"red","bold":true},{"text":"  -  ","color":"gray"},{"score":{"name":"#blue","objective":"mgs.mp.team"},"color":"blue","bold":true}]
execute if score #red mgs.mp.team > #blue mgs.mp.team run title @a[scores={mgs.mp.in_game=1,mgs.mp.team=1}] title {"translate":"mgs.victory","fallback":"VICTORY","color":"gold","bold":true}
execute if score #red mgs.mp.team > #blue mgs.mp.team run title @a[scores={mgs.mp.in_game=1,mgs.mp.team=2}] title {"translate":"mgs.defeat","fallback":"DEFEAT","color":"red","bold":true}
execute if score #blue mgs.mp.team > #red mgs.mp.team run title @a[scores={mgs.mp.in_game=1,mgs.mp.team=2}] title {"translate":"mgs.victory","fallback":"VICTORY","color":"gold","bold":true}
execute if score #blue mgs.mp.team > #red mgs.mp.team run title @a[scores={mgs.mp.in_game=1,mgs.mp.team=1}] title {"translate":"mgs.defeat","fallback":"DEFEAT","color":"red","bold":true}
$title @a[scores={mgs.mp.in_game=2}] title {"text":"$(team) Team Wins!","color":"gold","bold":true}

function mgs:v5.10.0/multiplayer/request_end

