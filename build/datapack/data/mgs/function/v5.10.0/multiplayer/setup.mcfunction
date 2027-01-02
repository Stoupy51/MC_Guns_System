
#> mgs:v5.10.0/multiplayer/setup
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

data modify storage mgs:temp _setup set value {mode:"multiplayer",map:"No map selected",map_color:"red",state:"",state_color:"gray"}
data modify storage mgs:temp _setup.map_id set from storage mgs:multiplayer game.map_id
function mgs:v5.10.0/shared/setup_map with storage mgs:temp _setup
execute if data storage mgs:multiplayer game{state:"lobby"} run data modify storage mgs:temp _setup merge value {state:"Not started",state_color:"gray"}
execute if data storage mgs:multiplayer game{state:"preparing"} run data modify storage mgs:temp _setup merge value {state:"Preparing",state_color:"yellow"}
execute if data storage mgs:multiplayer game{state:"active"} run data modify storage mgs:temp _setup merge value {state:"In progress",state_color:"green"}
execute if data storage mgs:multiplayer game{state:"ended"} run data modify storage mgs:temp _setup merge value {state:"End screen",state_color:"gold"}
function mgs:v5.10.0/multiplayer/read_gamemode_name
data modify storage mgs:temp _setup.gamemode set from storage mgs:temp gamemode_name
data modify storage mgs:temp _setup.score_limit set from storage mgs:multiplayer game.score_limit
execute store result score #setup_minutes mgs.data run data get storage mgs:multiplayer game.time_limit
execute store result storage mgs:temp _setup.minutes int 1 run scoreboard players operation #setup_minutes mgs.data /= #1200 mgs.data
data modify storage mgs:temp _setup.unit set value " min"
execute if data storage mgs:multiplayer game{gamemode:"snd"} run data modify storage mgs:temp _setup merge value {score_limit:"4 rounds",minutes:"2:30",unit:" a round"}
execute if data storage mgs:multiplayer game{gamemode:"demo"} run data modify storage mgs:temp _setup merge value {score_limit:"2 rounds",minutes:"3:00",unit:" a round"}
execute store result storage mgs:temp _setup.red int 1 if entity @a[scores={mgs.mp.in_game=1,mgs.mp.team=1}]
execute store result storage mgs:temp _setup.blue int 1 if entity @a[scores={mgs.mp.in_game=1,mgs.mp.team=2}]
execute store result storage mgs:temp _setup.players int 1 if entity @a[scores={mgs.mp.in_game=1}]
function mgs:v5.10.0/multiplayer/show_setup with storage mgs:temp _setup

