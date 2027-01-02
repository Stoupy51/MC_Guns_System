
#> mgs:v5.10.0/multiplayer/select_class
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#			mgs:v5.10.0/multiplayer/join_game
#			mgs:v5.10.0/missions/preload_complete [ as @a[scores={mgs.mi.in_game=1}] ]
#			mgs:v5.10.0/missions/join_game
#			mgs:v5.10.0/multiplayer/begin_prep [ as @a[scores={mgs.mp.in_game=1}] ]
#			string in mgs:v5.10.0/multiplayer/show_setup
#			string in mgs:v5.10.0/missions/show_setup
#			mgs:v5.10.0/multiplayer/host/join_countdown
#

data modify storage mgs:temp dialog set value {type:"minecraft:multi_action",title:{translate:"mgs.select_your_class_2",fallback:"Select Your Class",color:"gold",bold:true},body:{type:"minecraft:plain_message",width:300,contents:{translate:"mgs.pick_a_class_or_build_your_own",fallback:"Pick a class, or build your own",color:"gray"}},actions:[],columns:2,pause:false,after_action:"none",exit_action:{"label": {"translate": "mgs.cancel","fallback": "Cancel"}, "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1640"}}}

scoreboard players operation #class_trigger mgs.data = @s mgs.mp.class
execute if score #class_trigger mgs.data matches 0 if entity @s[tag=mgs.give_class_menu] run scoreboard players set #class_trigger mgs.data 1
execute if score #class_trigger mgs.data matches ..-1 run function mgs:v5.10.0/multiplayer/find_current_loadout
execute if score #class_trigger mgs.data matches 1.. run scoreboard players add #class_trigger mgs.data 10
data modify storage mgs:temp class_iter set from storage mgs:multiplayer classes_list
function mgs:v5.10.0/multiplayer/build_class_btn with storage mgs:temp class_iter[0]

data modify storage mgs:temp dialog.actions append value {label:["","📦 ",{translate:"mgs.my_loadouts",fallback:"My Loadouts",color:"yellow",bold:true}],tooltip:{translate:"mgs.the_classes_you_built",fallback:"The classes you built"},action:{type:"run_command",command:"/trigger mgs.player.config set 102"}}
data modify storage mgs:temp dialog.actions append value {label:["","🌍 ",{translate:"mgs.marketplace",fallback:"Marketplace",color:"light_purple",bold:true}],tooltip:{translate:"mgs.public_classes_of_every_player",fallback:"Public classes of every player"},action:{type:"run_command",command:"/trigger mgs.player.config set 101"}}
data modify storage mgs:temp dialog.actions append value {label:[{text:"+ ",color:"green",bold:true}, {translate:"mgs.create_a_loadout",fallback:"Create a loadout"}],tooltip:{translate:"mgs.build_a_class_from_scratch",fallback:"Build a class from scratch"},action:{type:"run_command",command:"/trigger mgs.player.config set 100"}}
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

