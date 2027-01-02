
#> mgs:v5.10.0/multiplayer/host/start
#
# @within	#mgs:multiplayer/host/start
#			mgs:v5.10.0/dialog/close_then
#
# @args		map_id (unknown)
#			gamemode (unknown)
#			players (unknown)
#

function #mgs:multiplayer/host/stop

$data modify storage mgs:multiplayer game merge value {map_id:"$(map_id)",gamemode:"$(gamemode)"}
execute if data storage mgs:multiplayer game{gamemode:"ffa"} run data modify storage mgs:multiplayer game merge value {score_limit:30,time_limit:12000}
execute if data storage mgs:multiplayer game{gamemode:"tdm"} run data modify storage mgs:multiplayer game merge value {score_limit:50,time_limit:12000}
execute if data storage mgs:multiplayer game{gamemode:"dom"} run data modify storage mgs:multiplayer game merge value {score_limit:200,time_limit:12000}
execute if data storage mgs:multiplayer game{gamemode:"hp"} run data modify storage mgs:multiplayer game merge value {score_limit:200,time_limit:12000}
execute if data storage mgs:multiplayer game{gamemode:"snd"} run data modify storage mgs:multiplayer game merge value {score_limit:30,time_limit:12000}
execute if data storage mgs:multiplayer game{gamemode:"demo"} run data modify storage mgs:multiplayer game merge value {score_limit:30,time_limit:12000}

scoreboard players set @a mgs.mp.in_game 0
$scoreboard players set $(players) mgs.mp.team 0
$scoreboard players set $(players) mgs.mp.in_game 1

scoreboard players set #mp_hosted mgs.data 1
# 2 while the map loads, 1 until the host begins, 0 from the countdown on
scoreboard players set #mp_host_wait mgs.data 2
function mgs:v5.10.0/multiplayer/start
execute if data storage mgs:multiplayer game{state:"preparing"} run return 1

scoreboard players set #mp_hosted mgs.data 0
scoreboard players set @a mgs.mp.in_game 0
return fail

