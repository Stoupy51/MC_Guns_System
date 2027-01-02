
#> mgs:v5.10.0/zombies/setup
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

data modify storage mgs:temp _setup set value {mode:"zombies",map:"No map selected",map_color:"red",state:"",state_color:"gray"}
data modify storage mgs:temp _setup.map_id set from storage mgs:zombies game.map_id
function mgs:v5.10.0/shared/setup_map with storage mgs:temp _setup
execute if data storage mgs:zombies game{state:"lobby"} run data modify storage mgs:temp _setup merge value {state:"Not started",state_color:"gray"}
execute if data storage mgs:zombies game{state:"preparing"} run data modify storage mgs:temp _setup merge value {state:"Preparing",state_color:"yellow"}
execute if data storage mgs:zombies game{state:"active"} run data modify storage mgs:temp _setup merge value {state:"In progress",state_color:"green"}
execute if data storage mgs:zombies game{state:"ended"} run data modify storage mgs:temp _setup merge value {state:"End screen",state_color:"gold"}
data modify storage mgs:temp _setup.variant set value "Vanilla"
execute if data storage mgs:zombies game{variant:"zonweeb"} run data modify storage mgs:temp _setup.variant set value "Zonweeb"
execute store result storage mgs:temp _setup.players int 1 if entity @a[scores={mgs.zb.in_game=1}]
function mgs:v5.10.0/zombies/show_setup with storage mgs:temp _setup

