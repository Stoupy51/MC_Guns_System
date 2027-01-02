
#> mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/preload_complete
#			mgs:v5.10.0/multiplayer/gamemodes/zones/show_holder
#

data modify storage mgs:temp sidebar set value {title:{translate:"mgs.domination",fallback:"Domination",color:"gold",bold:true},rows:[[" ⏱ ",[{score:{name:"#timer_min",objective:"mgs.data"},"color":"yellow"},{text:":"},{score:{name:"#timer_tens",objective:"mgs.data"}},{score:{name:"#timer_ones",objective:"mgs.data"}}]]," ",[["", " 🔴 ",{translate:"mgs.red",fallback:"Red",color:"red"}],[" ",{score:{name:"#red",objective:"mgs.mp.team"},color:"white"}]],[["", " 🔵 ",{translate:"mgs.blue",fallback:"Blue",color:"blue"}],[" ",{score:{name:"#blue",objective:"mgs.mp.team"},color:"white"}]]," "]}
data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"gray"}, {translate:"mgs.points_2",fallback:"Points"}],[""]]
execute as @e[type=minecraft:marker,tag=mgs.dom_label_A] run function mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar_point {letter:"A"}
execute as @e[type=minecraft:marker,tag=mgs.dom_label_B] run function mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar_point {letter:"B"}
execute as @e[type=minecraft:marker,tag=mgs.dom_label_C] run function mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar_point {letter:"C"}
execute as @e[type=minecraft:marker,tag=mgs.dom_label_D] run function mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar_point {letter:"D"}
execute as @e[type=minecraft:marker,tag=mgs.dom_label_E] run function mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar_point {letter:"E"}
data modify storage mgs:temp sidebar.rows append value " "
data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"gray"}, {translate:"mgs.first_to",fallback:"First to "}],{score:{name:"#score_limit",objective:"mgs.data"},color:"white"}]
function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar

