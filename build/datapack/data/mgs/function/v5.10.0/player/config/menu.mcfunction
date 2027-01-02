
#> mgs:v5.10.0/player/config/menu
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#			mgs:v5.10.0/player/config/toggle_hitmarker
#			mgs:v5.10.0/player/config/toggle_damage_debug
#

data modify storage mgs:temp dialog set value {type:"minecraft:multi_action",title:["","🎮 ",{translate:"mgs.player_settings",fallback:"Player Settings",color:"gold",bold:true}],actions:[],columns:2,pause:false,after_action:"none",exit_action:{"label": {"translate": "gui.done"}, "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1640"}}}
execute store result storage mgs:temp _levels.mp int 1 run scoreboard players get @s mgs.mp.xp_level
execute store result storage mgs:temp _levels.zb int 1 run scoreboard players get @s mgs.zb.xp_level
function mgs:v5.10.0/player/config/show_levels with storage mgs:temp _levels
execute if score #public_lobby mgs.config matches 1 run function mgs:v5.10.0/lobby/menu_buttons
function mgs:v5.10.0/lobby/watch/menu_buttons

execute unless score @s mgs.player.hitmarker matches 0 run data modify storage mgs:temp dialog.actions append value {label:["",{translate:"mgs.hitmarker_sound",fallback:"Hitmarker Sound: "},{text:"ON ✔",color:"green"}],tooltip:{translate:"mgs.toggle_hitmarker_sound_on_entity_hit",fallback:"Toggle hitmarker sound on entity hit"},action:{type:"run_command",command:"/trigger mgs.player.config set 2"}}
execute if score @s mgs.player.hitmarker matches 0 run data modify storage mgs:temp dialog.actions append value {label:["",{translate:"mgs.hitmarker_sound",fallback:"Hitmarker Sound: "},[{translate:"mgs.off",fallback:"OFF",color:"red"}, " ✘"]],tooltip:{translate:"mgs.toggle_hitmarker_sound_on_entity_hit",fallback:"Toggle hitmarker sound on entity hit"},action:{type:"run_command",command:"/trigger mgs.player.config set 2"}}

execute if score @s mgs.player.damage_debug matches 1 run data modify storage mgs:temp dialog.actions append value {label:["",{translate:"mgs.damage_debug_2",fallback:"Damage Debug: "},{text:"ON ✔",color:"green"}],tooltip:{translate:"mgs.toggle_damage_numbers_in_chat",fallback:"Toggle damage numbers in chat"},action:{type:"run_command",command:"/trigger mgs.player.config set 3"}}
execute unless score @s mgs.player.damage_debug matches 1 run data modify storage mgs:temp dialog.actions append value {label:["",{translate:"mgs.damage_debug_2",fallback:"Damage Debug: "},[{translate:"mgs.off",fallback:"OFF",color:"red"}, " ✘"]],tooltip:{translate:"mgs.toggle_damage_numbers_in_chat",fallback:"Toggle damage numbers in chat"},action:{type:"run_command",command:"/trigger mgs.player.config set 3"}}

data modify storage mgs:temp dialog.actions append value {label:["","⚔ ",{translate:"mgs.multiplayer_class",fallback:"Multiplayer Class",color:"aqua",bold:true}],tooltip:{translate:"mgs.open_multiplayer_class_selection_menu",fallback:"Open multiplayer class selection menu"},action:{type:"run_command",command:"/trigger mgs.player.config set 4"}}
data modify storage mgs:temp dialog.actions append value {label:["","📊 ",{translate:"mgs.my_stats",fallback:"My Stats",color:"green",bold:true}],tooltip:{translate:"mgs.your_stats_in_every_mode",fallback:"Your stats in every mode"},action:{type:"run_command",command:"/trigger mgs.player.config set 1610"}}
data modify storage mgs:temp dialog.actions append value {label:["","👥 ",{translate:"mgs.players",fallback:"Players",color:"yellow",bold:true}],tooltip:{translate:"mgs.every_known_player_and_their_stats",fallback:"Every known player and their stats"},action:{type:"run_command",command:"/trigger mgs.player.config set 90000"}}
data modify storage mgs:temp dialog.actions append value {label:["","🏆 ",{translate:"mgs.leaderboards",fallback:"Leaderboards",color:"gold",bold:true}],tooltip:{translate:"mgs.levels_best_rounds_and_best_mission_times",fallback:"Levels, best rounds and best mission times"},action:{type:"run_command",command:"/trigger mgs.player.config set 1630"}}
data modify storage mgs:temp dialog.actions append value {label:["","🔪 ",{translate:"mgs.zombies_knife_camo",fallback:"Zombies Knife Camo",color:"gold",bold:true}],tooltip:{translate:"mgs.camos_unlocked_by_your_zombies_level",fallback:"Camos unlocked by your Zombies level"},action:{type:"run_command",command:"/trigger mgs.player.config set 1620"}}
execute if entity @s[tag=mgs.config_access] run data modify storage mgs:temp dialog.actions append value {label:["","☣ ",{translate:"mgs.configuration",fallback:"Configuration",color:"red",bold:true}],tooltip:{translate:"mgs.game_modes_and_server_settings_operators_only",fallback:"Game modes and server settings (operators only)"},action:{type:"show_dialog",dialog:"mgs:v5.10.0/config"}}

function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

