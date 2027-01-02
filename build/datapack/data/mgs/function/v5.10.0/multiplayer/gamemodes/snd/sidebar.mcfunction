
#> mgs:v5.10.0/multiplayer/gamemodes/snd/sidebar
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/preload_complete
#			mgs:v5.10.0/multiplayer/gamemodes/snd/tick
#

data modify storage mgs:temp sidebar set value {title:{translate:"mgs.search_destroy",fallback:"Search & Destroy",color:"gold",bold:true},rows:[[" ⏱ ",[{score:{name:"#timer_min",objective:"mgs.data"},"color":"yellow"},{text:":"},{score:{name:"#timer_tens",objective:"mgs.data"}},{score:{name:"#timer_ones",objective:"mgs.data"}}]]," ",[["", " 🔴 ",{translate:"mgs.red",fallback:"Red",color:"red"}],[" ",{score:{name:"#red",objective:"mgs.mp.team"},color:"white"}]],[["", " 🔵 ",{translate:"mgs.blue",fallback:"Blue",color:"blue"}],[" ",{score:{name:"#blue",objective:"mgs.mp.team"},color:"white"}]]," "]}
data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"gray"}, {translate:"mgs.round_2",fallback:"Round "}],{score:{name:"#snd_round",objective:"mgs.data"},color:"white"}]
execute if score #snd_attackers mgs.data matches 1 run data modify storage mgs:temp sidebar.rows append value [[" ⚔ ",{translate:"mgs.attack",fallback:"Attack",color:"gray"}],{translate:"mgs.red",fallback:"Red",color:"red"}]
execute if score #snd_attackers mgs.data matches 2 run data modify storage mgs:temp sidebar.rows append value [[" ⚔ ",{translate:"mgs.attack",fallback:"Attack",color:"gray"}],{translate:"mgs.blue",fallback:"Blue",color:"blue"}]
execute if score #snd_bomb_state mgs.data matches 0 unless entity @a[tag=mgs.snd_carrier] run data modify storage mgs:temp sidebar.rows append value [[" 💣 ",{translate:"mgs.bomb_2",fallback:"Bomb",color:"gray"}],{translate:"mgs.loose",fallback:"Loose",color:"gray"}]
execute if score #snd_bomb_state mgs.data matches 0 if entity @a[tag=mgs.snd_carrier] run data modify storage mgs:temp sidebar.rows append value [[" 💣 ",{translate:"mgs.bomb_2",fallback:"Bomb",color:"gray"}],{translate:"mgs.carried",fallback:"Carried",color:"gold"}]
execute if score #snd_bomb_state mgs.data matches 2 run data modify storage mgs:temp sidebar.rows append value [[" 💣 ",{translate:"mgs.bomb_2",fallback:"Bomb",color:"gray"}],{translate:"mgs.planted",fallback:"PLANTED",color:"red",bold:true}]
data modify storage mgs:temp sidebar.rows append value " "
data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"gray"}, {translate:"mgs.first_to",fallback:"First to "}],{score:{name:"#snd_win_threshold",objective:"mgs.data"},color:"white"}]
function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar

