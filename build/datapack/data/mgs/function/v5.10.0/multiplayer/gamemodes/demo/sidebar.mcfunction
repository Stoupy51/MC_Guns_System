
#> mgs:v5.10.0/multiplayer/gamemodes/demo/sidebar
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/preload_complete
#			mgs:v5.10.0/multiplayer/gamemodes/demo/tick
#

data modify storage mgs:temp sidebar set value {title:{translate:"mgs.demolition",fallback:"Demolition",color:"gold",bold:true},rows:[[" ⏱ ",[{score:{name:"#timer_min",objective:"mgs.data"},"color":"yellow"},{text:":"},{score:{name:"#timer_tens",objective:"mgs.data"}},{score:{name:"#timer_ones",objective:"mgs.data"}}]]," ",[["", " 🔴 ",{translate:"mgs.red",fallback:"Red",color:"red"}],[" ",{score:{name:"#red",objective:"mgs.mp.team"},color:"white"}]],[["", " 🔵 ",{translate:"mgs.blue",fallback:"Blue",color:"blue"}],[" ",{score:{name:"#blue",objective:"mgs.mp.team"},color:"white"}]]," "]}
data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"gray"}, {translate:"mgs.round_2",fallback:"Round "}],{score:{name:"#demo_round",objective:"mgs.data"},color:"white"}]
execute if score #demo_attackers mgs.data matches 1 run data modify storage mgs:temp sidebar.rows append value [[" ⚔ ",{translate:"mgs.attack",fallback:"Attack",color:"gray"}],{translate:"mgs.red",fallback:"Red",color:"red"}]
execute if score #demo_attackers mgs.data matches 2 run data modify storage mgs:temp sidebar.rows append value [[" ⚔ ",{translate:"mgs.attack",fallback:"Attack",color:"gray"}],{translate:"mgs.blue",fallback:"Blue",color:"blue"}]
execute if score #demo_round mgs.data matches 3.. run data modify storage mgs:temp sidebar.rows[-1][0] set value [" ⚡ ",{translate:"mgs.decider",fallback:"Decider",color:"gold"}]
data modify storage mgs:temp sidebar.rows append value " "
execute if entity @e[type=minecraft:marker,tag=mgs.demo_site_A,scores={mgs.demo_state=0}] run data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"white"}, {translate:"mgs.site_a",fallback:"Site A"}],["🔹 ",{translate:"mgs.intact",fallback:"Intact",color:"white"}]]
execute if entity @e[type=minecraft:marker,tag=mgs.demo_site_A,scores={mgs.demo_state=1}] run data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"red"}, {translate:"mgs.site_a",fallback:"Site A"}],["💣 ",{translate:"mgs.planted",fallback:"PLANTED",color:"red"}]]
execute if entity @e[type=minecraft:marker,tag=mgs.demo_site_A,scores={mgs.demo_state=2}] run data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"gray"}, {translate:"mgs.site_a",fallback:"Site A"}],["💥 ",{translate:"mgs.destroyed",fallback:"Destroyed",color:"gray"}]]
execute if entity @e[type=minecraft:marker,tag=mgs.demo_site_B,scores={mgs.demo_state=0}] run data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"white"}, {translate:"mgs.site_b",fallback:"Site B"}],["🔹 ",{translate:"mgs.intact",fallback:"Intact",color:"white"}]]
execute if entity @e[type=minecraft:marker,tag=mgs.demo_site_B,scores={mgs.demo_state=1}] run data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"red"}, {translate:"mgs.site_b",fallback:"Site B"}],["💣 ",{translate:"mgs.planted",fallback:"PLANTED",color:"red"}]]
execute if entity @e[type=minecraft:marker,tag=mgs.demo_site_B,scores={mgs.demo_state=2}] run data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"gray"}, {translate:"mgs.site_b",fallback:"Site B"}],["💥 ",{translate:"mgs.destroyed",fallback:"Destroyed",color:"gray"}]]
function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar

