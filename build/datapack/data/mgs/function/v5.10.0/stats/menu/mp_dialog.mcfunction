
#> mgs:v5.10.0/stats/menu/mp_dialog
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/mp with storage mgs:temp _sv.d
#
# @args		games (int)
#			kills (int)
#			wins (int)
#			deaths (int)
#			losses (int)
#			headshots (int)
#			time (int)
#			shots (int)
#			hits (int)
#			objectives (int)
#			captures (int)
#			plants (int)
#			defuses (int)
#			i (unknown)
#			name (unknown)
#			games_pad (unknown)
#			kills_pad (unknown)
#			wins_pad (unknown)
#			deaths_pad (unknown)
#			losses_pad (unknown)
#			kd_pad (unknown)
#			kd (unknown)
#			win_rate_pad (unknown)
#			win_rate (unknown)
#			headshots_pad (unknown)
#			time_pad (unknown)
#			accuracy_pad (unknown)
#			accuracy (unknown)
#			shots_pad (unknown)
#			hits_pad (unknown)
#			ffa_pad (unknown)
#			ffa (unknown)
#			tdm_pad (unknown)
#			tdm (unknown)
#			dom_pad (unknown)
#			dom (unknown)
#			objectives_pad (unknown)
#			hp_pad (unknown)
#			hp (unknown)
#			captures_pad (unknown)
#			snd_pad (unknown)
#			snd (unknown)
#			plants_pad (unknown)
#			demo_pad (unknown)
#			demo (unknown)
#			defuses_pad (unknown)
#

$scoreboard players set #st_t mgs.data $(i)
scoreboard players operation #st_t mgs.data *= #4 mgs.data
scoreboard players add #st_t mgs.data 99999
execute store result storage mgs:temp _sv.t.trigger_zb int 1 run scoreboard players add #st_t mgs.data 1
execute store result storage mgs:temp _sv.t.trigger_mp int 1 run scoreboard players add #st_t mgs.data 1
execute store result storage mgs:temp _sv.t.trigger_mi int 1 run scoreboard players add #st_t mgs.data 1
$data modify storage mgs:temp dialog set value {type:"minecraft:notice",title:["",{text:"$(name)",color:"gold",bold:true},[{text:" - ",color:"yellow"}, {translate:"mgs.multiplayer",fallback:"Multiplayer"}]],body:[{type:"minecraft:plain_message",width:400,contents:["","🏆 ",{translate:"mgs.matches",fallback:"Matches",color:"gold",bold:true},{text:"!#*-.",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},"⚔ ",{translate:"mgs.combat",fallback:"Combat",color:"gold",bold:true},{text:"#+-.",font:"mgs:blanks"},"\n",{translate:"mgs.games_played",fallback:"Games played",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"......................$(games_pad) ",color:"dark_gray"},"$(games)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.kills",fallback:"Kills",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..............................................$(kills_pad) ",color:"dark_gray"},"$(kills)","\n",{translate:"mgs.wins_2",fallback:"Wins",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..............................................$(wins_pad) ",color:"dark_gray"},"$(wins)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.deaths",fallback:"Deaths",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".......................................$(deaths_pad) ",color:"dark_gray"},"$(deaths)","\n",{translate:"mgs.losses",fallback:"Losses",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"......................................$(losses_pad) ",color:"dark_gray"},"$(losses)",{text:"*+",font:"mgs:blanks"},{text:"K/D",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".................................................$(kd_pad) ",color:"dark_gray"},"$(kd)","\n",{translate:"mgs.win_rate",fallback:"Win rate",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"......................................$(win_rate_pad) ",color:"dark_gray"},"$(win_rate)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.headshots",fallback:"Headshots",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..............................$(headshots_pad) ",color:"dark_gray"},"$(headshots)","\n",{translate:"mgs.time_played",fallback:"Time played",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"............................$(time_pad) ",color:"dark_gray"},"$(time)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.accuracy",fallback:"Accuracy",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..................................$(accuracy_pad) ",color:"dark_gray"},"$(accuracy)","\n",{text:"*-/",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},{translate:"mgs.bullets_fired",fallback:"Bullets fired",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"........................$(shots_pad) ",color:"dark_gray"},"$(shots)","\n","🎮 ",{translate:"mgs.wins_2",fallback:"Wins",color:"gold",bold:true},{text:"#/",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},{translate:"mgs.targets_hit",fallback:"Targets hit",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"............................$(hits_pad) ",color:"dark_gray"},"$(hits)","\n",{translate:"mgs.free_for_all",fallback:"Free For All",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"...........................$(ffa_pad) ",color:"dark_gray"},"$(ffa)",{text:"*+",font:"mgs:blanks"},{text:"*-/",font:"mgs:blanks"},"\n",{translate:"mgs.team_deathmatch",fallback:"Team Deathmatch",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"................$(tdm_pad) ",color:"dark_gray"},"$(tdm)",{text:"*+",font:"mgs:blanks"},"🎯 ",{translate:"mgs.objectives",fallback:"Objectives",color:"gold",bold:true},{text:"#*+.",font:"mgs:blanks"},"\n",{translate:"mgs.domination",fallback:"Domination",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".................................$(dom_pad) ",color:"dark_gray"},"$(dom)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.objectives",fallback:"Objectives",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".............................$(objectives_pad) ",color:"dark_gray"},"$(objectives)","\n",{translate:"mgs.hardpoint",fallback:"Hardpoint",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..................................$(hp_pad) ",color:"dark_gray"},"$(hp)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.captures",fallback:"Captures",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".................................$(captures_pad) ",color:"dark_gray"},"$(captures)","\n",{translate:"mgs.search_and_destroy",fallback:"Search and Destroy",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".......$(snd_pad) ",color:"dark_gray"},"$(snd)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.bomb_plants",fallback:"Bomb plants",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"..........................$(plants_pad) ",color:"dark_gray"},"$(plants)","\n",{translate:"mgs.demolition",fallback:"Demolition",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"..................................$(demo_pad) ",color:"dark_gray"},"$(demo)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.bomb_defuses",fallback:"Bomb defuses",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:".....................$(defuses_pad) ",color:"dark_gray"},"$(defuses)"]}],pause:false,after_action:"none",action:{"label": {"translate": "gui.done"}, "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1640"}}}
function mgs:v5.10.0/stats/menu/mp_tabs with storage mgs:temp _sv.t
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

