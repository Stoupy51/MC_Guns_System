
#> mgs:v5.10.0/stats/menu/players_body
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/stats/menu/players_list with storage mgs:temp _sp
#
# @args		total (unknown)
#

$data modify storage mgs:temp dialog.body append value {type:"minecraft:plain_message",contents:["",{translate:"mgs.known_players",fallback:"Known players",color:"gray"},": ",{text:"$(total)",color:"white"}]}
data modify storage mgs:temp dialog.body append value {type:"minecraft:plain_message",width:400,contents:["",{translate:"mgs.most_time_played_first",fallback:"Most time played first",color:"gray"},"    ⚔ ",{translate:"mgs.multiplayer_level_3",fallback:"Multiplayer level",color:"gold"},"    🧟 ",{translate:"mgs.zombies_level_3",fallback:"Zombies level",color:"green"}]}

