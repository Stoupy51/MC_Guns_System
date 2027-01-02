
#> mgs:v5.10.0/missions/setup
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

data modify storage mgs:temp _setup set value {mode:"missions",map:"No map selected",map_color:"red",state:"",state_color:"gray"}
data modify storage mgs:temp _setup.map_id set from storage mgs:missions game.map_id
function mgs:v5.10.0/shared/setup_map with storage mgs:temp _setup
execute if data storage mgs:missions game{state:"lobby"} run data modify storage mgs:temp _setup merge value {state:"Not started",state_color:"gray"}
execute if data storage mgs:missions game{state:"preparing"} run data modify storage mgs:temp _setup merge value {state:"Preparing",state_color:"yellow"}
execute if data storage mgs:missions game{state:"active"} run data modify storage mgs:temp _setup merge value {state:"In progress",state_color:"green"}
execute if data storage mgs:missions game{state:"ended"} run data modify storage mgs:temp _setup merge value {state:"End screen",state_color:"gold"}
execute store result storage mgs:temp _setup.players int 1 if entity @a[scores={mgs.mi.in_game=1}]
function mgs:v5.10.0/missions/show_setup with storage mgs:temp _setup

