
#> mgs:v5.10.0/stats/menu/zb_dialog
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/zb with storage mgs:temp _sv.d
#
# @args		best_round (int)
#			kills (int)
#			rounds (int)
#			headshots (int)
#			games (int)
#			time (int)
#			shots (int)
#			hits (int)
#			downs (int)
#			points_earned (int)
#			deaths (int)
#			points_spent (int)
#			revives (int)
#			doors (int)
#			perks (int)
#			wallbuys (int)
#			pap (int)
#			boxes (int)
#			powerups (int)
#			barricades (int)
#			traps (int)
#			power (int)
#			i (unknown)
#			name (unknown)
#			best_round_pad (unknown)
#			kills_pad (unknown)
#			rounds_pad (unknown)
#			headshots_pad (unknown)
#			games_pad (unknown)
#			accuracy_pad (unknown)
#			accuracy (unknown)
#			time_pad (unknown)
#			shots_pad (unknown)
#			hits_pad (unknown)
#			downs_pad (unknown)
#			points_earned_pad (unknown)
#			deaths_pad (unknown)
#			points_spent_pad (unknown)
#			revives_pad (unknown)
#			doors_pad (unknown)
#			perks_pad (unknown)
#			wallbuys_pad (unknown)
#			pap_pad (unknown)
#			boxes_pad (unknown)
#			powerups_pad (unknown)
#			barricades_pad (unknown)
#			traps_pad (unknown)
#			power_pad (unknown)
#

$scoreboard players set #st_t mgs.data $(i)
scoreboard players operation #st_t mgs.data *= #4 mgs.data
scoreboard players add #st_t mgs.data 99999
execute store result storage mgs:temp _sv.t.trigger_zb int 1 run scoreboard players add #st_t mgs.data 1
execute store result storage mgs:temp _sv.t.trigger_mp int 1 run scoreboard players add #st_t mgs.data 1
execute store result storage mgs:temp _sv.t.trigger_mi int 1 run scoreboard players add #st_t mgs.data 1
$data modify storage mgs:temp dialog set value {type:"minecraft:notice",title:["",{text:"$(name)",color:"gold",bold:true},[{text:" - ",color:"yellow"}, {translate:"mgs.zombies",fallback:"Zombies"}]],body:[{type:"minecraft:plain_message",width:400,contents:["","🧟 ",{translate:"mgs.games",fallback:"Games",color:"gold",bold:true},{text:"!#&+-.",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},"⚔ ",{translate:"mgs.combat",fallback:"Combat",color:"gold",bold:true},{text:"#+-.",font:"mgs:blanks"},"\n",{translate:"mgs.best_round",fallback:"Best round",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"............................$(best_round_pad) ",color:"dark_gray"},"$(best_round)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.kills",fallback:"Kills",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..............................................$(kills_pad) ",color:"dark_gray"},"$(kills)","\n",{translate:"mgs.rounds_survived",fallback:"Rounds survived",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..............$(rounds_pad) ",color:"dark_gray"},"$(rounds)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.headshots",fallback:"Headshots",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..............................$(headshots_pad) ",color:"dark_gray"},"$(headshots)","\n",{translate:"mgs.games_played",fallback:"Games played",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"......................$(games_pad) ",color:"dark_gray"},"$(games)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.accuracy",fallback:"Accuracy",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..................................$(accuracy_pad) ",color:"dark_gray"},"$(accuracy)","\n",{translate:"mgs.time_played",fallback:"Time played",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"............................$(time_pad) ",color:"dark_gray"},"$(time)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.bullets_fired",fallback:"Bullets fired",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"........................$(shots_pad) ",color:"dark_gray"},"$(shots)","\n",{text:"*-/",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},{translate:"mgs.targets_hit",fallback:"Targets hit",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"............................$(hits_pad) ",color:"dark_gray"},"$(hits)","\n","💰 ",{translate:"mgs.points_2",fallback:"Points",color:"gold",bold:true},{text:"#&+-.",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},{translate:"mgs.downs",fallback:"Downs",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".........................................$(downs_pad) ",color:"dark_gray"},"$(downs)","\n",{translate:"mgs.points_earned",fallback:"Points earned",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".....................$(points_earned_pad) ",color:"dark_gray"},"$(points_earned)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.bleed_outs",fallback:"Bleed-outs",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"............................$(deaths_pad) ",color:"dark_gray"},"$(deaths)","\n",{translate:"mgs.points_spent",fallback:"Points spent",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".........................$(points_spent_pad) ",color:"dark_gray"},"$(points_spent)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.revives",fallback:"Revives",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".....................................$(revives_pad) ",color:"dark_gray"},"$(revives)","\n",{text:"*-/",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},{text:"*-/",font:"mgs:blanks"},"\n","🛠 ",{translate:"mgs.on_the_map",fallback:"On the map",color:"gold",bold:true},{text:"#*+.",font:"mgs:blanks"},{text:"*+",font:"mgs:blanks"},{text:"*-/",font:"mgs:blanks"},"\n",{translate:"mgs.doors_opened",fallback:"Doors opened",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".....................$(doors_pad) ",color:"dark_gray"},"$(doors)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.perks",fallback:"Perks",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:".........................................$(perks_pad) ",color:"dark_gray"},"$(perks)","\n",{translate:"mgs.wall_weapons_bought",fallback:"Wall weapons bought",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".....$(wallbuys_pad) ",color:"dark_gray"},"$(wallbuys)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.pack_a_punch_2",fallback:"Pack-a-Punch",color:"gray"},{text:"!&",font:"mgs:blanks"},{text:"....................$(pap_pad) ",color:"dark_gray"},"$(pap)","\n",{translate:"mgs.mystery_boxes",fallback:"Mystery boxes",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"...................$(boxes_pad) ",color:"dark_gray"},"$(boxes)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.power_ups",fallback:"Power-ups",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".............................$(powerups_pad) ",color:"dark_gray"},"$(powerups)","\n",{translate:"mgs.barricades_repaired",fallback:"Barricades repaired",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"....$(barricades_pad) ",color:"dark_gray"},"$(barricades)",{text:"*+",font:"mgs:blanks"},{translate:"mgs.traps",fallback:"Traps",color:"gray"},{text:"&",font:"mgs:blanks"},{text:".........................................$(traps_pad) ",color:"dark_gray"},"$(traps)","\n",{translate:"mgs.power_turned_on",fallback:"Power turned on",color:"gray"},{text:"&",font:"mgs:blanks"},{text:"..............$(power_pad) ",color:"dark_gray"},"$(power)",{text:"*+",font:"mgs:blanks"},{text:"*-/",font:"mgs:blanks"}]}],pause:false,after_action:"none",action:{"label": {"translate": "gui.done"}, "action": {"type": "run_command", "command": "/trigger mgs.player.config set 1640"}}}
function mgs:v5.10.0/stats/menu/zb_tabs with storage mgs:temp _sv.t
function mgs:v5.10.0/multiplayer/show_dialog with storage mgs:temp

