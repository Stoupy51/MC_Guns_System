
#> mgs:v5.10.0/zombies/passive_ability_menu
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#			mgs:v5.10.0/zombies/preload_complete [ as @a[scores={mgs.zb.in_game=1}] ]
#			mgs:v5.10.0/zombies/join_game
#			mgs:v5.10.0/zombies/passive_ability_pick
#

execute unless data storage mgs:zombies game{variant:"zonweeb"} run return fail
data modify storage mgs:temp dialog set value {type:"minecraft:multi_action",title:["","🧟 ",{translate:"mgs.one_passive_one_ability",fallback:"One passive, one ability",color:"dark_green",bold:true}," 🧟"],body:[{type:"minecraft:plain_message",width:400,contents:["","💰  ",{translate:"mgs.x1_2_points",fallback:"x1.2 Points",color:"gold"},[{text:"  ",color:"gray"}, {translate:"mgs.your_kills_pay_20_more_2",fallback:"your kills pay 20% more"}]]},{type:"minecraft:plain_message",width:400,contents:["","⏱  ",{translate:"mgs.x1_5_power_ups",fallback:"x1.5 Power-ups",color:"aqua"},{translate:"mgs.they_last_50_longer_for_the_whole_team_2",fallback:"  they last 50% longer for the whole team",color:"gray"}]},{type:"minecraft:plain_message",width:400,contents:["","🏃  ",{translate:"mgs.coward",fallback:"Coward",color:"yellow"},{translate:"mgs.under_half_health_you_escape_to_a_spawn_once_a_round_2",fallback:"  under half health, you escape to a spawn, once a round",color:"gray"}]},{type:"minecraft:plain_message",width:400,contents:["","🛡  ",{translate:"mgs.guardian",fallback:"Guardian",color:"green"},{translate:"mgs.an_iron_golem_fights_beside_you_every_round_2",fallback:"  an iron golem fights beside you every round",color:"gray"}]}],actions:[{label:["","💰 ",{translate:"mgs.x1_2_points",fallback:"x1.2 Points",color:"gold"}],tooltip:{translate:"mgs.your_kills_pay_20_more",fallback:"Your kills pay 20% more"},action:{type:"run_command",command:"/trigger mgs.player.config set 6"}},{label:["","⏱ ",{translate:"mgs.x1_5_power_ups",fallback:"x1.5 Power-ups",color:"aqua"}],tooltip:{translate:"mgs.they_last_50_longer_for_the_whole_team",fallback:"They last 50% longer for the whole team"},action:{type:"run_command",command:"/trigger mgs.player.config set 7"}},{label:["","🏃 ",{translate:"mgs.coward",fallback:"Coward",color:"yellow"}],tooltip:{translate:"mgs.under_half_health_you_escape_to_a_spawn_once_a_round",fallback:"Under half health, you escape to a spawn, once a round"},action:{type:"run_command",command:"/trigger mgs.player.config set 8"}},{label:["","🛡 ",{translate:"mgs.guardian",fallback:"Guardian",color:"green"}],tooltip:{translate:"mgs.an_iron_golem_fights_beside_you_every_round",fallback:"An iron golem fights beside you every round"},action:{type:"run_command",command:"/trigger mgs.player.config set 9"}}],columns:2,pause:false,after_action:"none",exit_action:{"label": "Skip", "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1640"}}}
execute if score @s mgs.zb.passive matches 1 run data modify storage mgs:temp dialog.actions[0].label append value "  ✅"
execute if score @s mgs.zb.passive matches 2 run data modify storage mgs:temp dialog.actions[1].label append value "  ✅"
execute if score @s mgs.zb.ability matches 1 run data modify storage mgs:temp dialog.actions[2].label append value "  ✅"
execute if score @s mgs.zb.ability matches 2 run data modify storage mgs:temp dialog.actions[3].label append value "  ✅"
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

