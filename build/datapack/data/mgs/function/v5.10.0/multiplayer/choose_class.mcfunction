
#> mgs:v5.10.0/multiplayer/choose_class
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process {class:1,name:"Assault"}
#			mgs:v5.10.0/player/config/process {class:2,name:"Rifleman"}
#			mgs:v5.10.0/player/config/process {class:3,name:"Support"}
#			mgs:v5.10.0/player/config/process {class:4,name:"Sniper"}
#			mgs:v5.10.0/player/config/process {class:5,name:"SMG"}
#			mgs:v5.10.0/player/config/process {class:6,name:"Shotgunner"}
#			mgs:v5.10.0/player/config/process {class:7,name:"Engineer"}
#			mgs:v5.10.0/player/config/process {class:8,name:"Medic"}
#			mgs:v5.10.0/player/config/process {class:9,name:"Marksman"}
#			mgs:v5.10.0/player/config/process {class:10,name:"Heavy"}
#			mgs:v5.10.0/multiplayer/custom/select with storage mgs:temp _loadout
#
# @args		class (int)
#			name (string)
#

scoreboard players set #class_live mgs.data 0
execute if score @s mgs.mp.in_game matches 1 if data storage mgs:multiplayer game{state:"active"} run scoreboard players set #class_live mgs.data 1
execute if score @s mgs.mi.in_game matches 1 if data storage mgs:missions game{state:"active"} run scoreboard players set #class_live mgs.data 1

# The first pick of someone who had none does not wait for a respawn (see apply_class).
execute if score #class_live mgs.data matches 1 unless score @s mgs.mp.class matches ..-1 unless score @s mgs.mp.class matches 1.. run scoreboard players set #class_live mgs.data 2
$scoreboard players set @s mgs.mp.class $(class)
execute if score #class_live mgs.data matches 2 run function mgs:v5.10.0/multiplayer/apply_class

$execute unless score #class_live mgs.data matches 1 unless entity @s[tag=mgs.config_access] run tellraw @s ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"translate":"mgs.class_set_to","fallback":"Class set to"}," "],{"text":"$(name)","color":"green","bold":true}]
$execute unless score #class_live mgs.data matches 1 if entity @s[tag=mgs.config_access] run tellraw @s ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"translate":"mgs.class_set_to","fallback":"Class set to"}," "],{"text":"$(name)","color":"green","bold":true},{"text":" [✔]","color":"gold","hover_event":{"action":"show_text","value":{"translate":"mgs.click_here_to_apply_immediately_op_only","fallback":"Click here to apply immediately (OP only)","color":"yellow"}},"click_event":{"action":"run_command","command":"/function mgs:v5.10.0/multiplayer/apply_class"}}]
$execute if score #class_live mgs.data matches 1 unless entity @s[tag=mgs.config_access] run tellraw @s ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"translate":"mgs.class_set_to","fallback":"Class set to"}," "],{"text":"$(name)","color":"green","bold":true},[{"text":" - ","color":"yellow"}, {"translate":"mgs.will_apply_on_respawn","fallback":"will apply on respawn"}]]
$execute if score #class_live mgs.data matches 1 if entity @s[tag=mgs.config_access] run tellraw @s ["",[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],["",{"translate":"mgs.class_set_to","fallback":"Class set to"}," "],{"text":"$(name)","color":"green","bold":true},[{"text":" - ","color":"yellow"}, {"translate":"mgs.will_apply_on_respawn","fallback":"will apply on respawn"}],{"text":" [✔]","color":"gold","hover_event":{"action":"show_text","value":{"translate":"mgs.click_here_to_apply_immediately_op_only","fallback":"Click here to apply immediately (OP only)","color":"yellow"}},"click_event":{"action":"run_command","command":"/function mgs:v5.10.0/multiplayer/apply_class"}}]

