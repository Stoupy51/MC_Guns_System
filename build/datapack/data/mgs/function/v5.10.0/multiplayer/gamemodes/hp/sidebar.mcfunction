
#> mgs:v5.10.0/multiplayer/gamemodes/hp/sidebar
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/preload_complete
#			mgs:v5.10.0/multiplayer/gamemodes/zones/show_holder
#			mgs:v5.10.0/multiplayer/gamemodes/hp/load_zone
#

data modify storage mgs:temp sidebar set value {title:{translate:"mgs.hardpoint",fallback:"Hardpoint",color:"gold",bold:true},rows:[[" ⏱ ",[{score:{name:"#timer_min",objective:"mgs.data"},"color":"yellow"},{text:":"},{score:{name:"#timer_tens",objective:"mgs.data"}},{score:{name:"#timer_ones",objective:"mgs.data"}}]]," ",[["", " 🔴 ",{translate:"mgs.red",fallback:"Red",color:"red"}],[" ",{score:{name:"#red",objective:"mgs.mp.team"},color:"white"}]],[["", " 🔵 ",{translate:"mgs.blue",fallback:"Blue",color:"blue"}],[" ",{score:{name:"#blue",objective:"mgs.mp.team"},color:"white"}]]," "]}
execute if score #zone_holder mgs.data matches 0 run data modify storage mgs:temp sidebar.rows append value [[[{text:" ",color:"gray"}, {translate:"mgs.zone",fallback:"Zone "}],{text:"",color:"yellow"}],["",{translate:"mgs.nobody",fallback:"Nobody",color:"gray"}]]
execute if score #zone_holder mgs.data matches 1 run data modify storage mgs:temp sidebar.rows append value [[[{text:" ",color:"gray"}, {translate:"mgs.zone",fallback:"Zone "}],{text:"",color:"yellow"}],["",{translate:"mgs.red",fallback:"Red",color:"red"}]]
execute if score #zone_holder mgs.data matches 2 run data modify storage mgs:temp sidebar.rows append value [[[{text:" ",color:"gray"}, {translate:"mgs.zone",fallback:"Zone "}],{text:"",color:"yellow"}],["",{translate:"mgs.blue",fallback:"Blue",color:"blue"}]]
execute if score #zone_holder mgs.data matches 3 run data modify storage mgs:temp sidebar.rows append value [[[{text:" ",color:"gray"}, {translate:"mgs.zone",fallback:"Zone "}],{text:"",color:"yellow"}],["",{translate:"mgs.contested",fallback:"Contested",color:"yellow"}]]
data modify storage mgs:temp sidebar.rows[-1][0][1].text set from storage mgs:temp _hp_pos.label
data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"gray"}, {translate:"mgs.moves_in",fallback:"Moves in"}],[{score:{name:"#hp_rotate_sec",objective:"mgs.data"},color:"white"},{text:"s",color:"gray"}]]
data modify storage mgs:temp sidebar.rows append value " "
data modify storage mgs:temp sidebar.rows append value [[{text:" ",color:"gray"}, {translate:"mgs.first_to",fallback:"First to "}],{score:{name:"#score_limit",objective:"mgs.data"},color:"white"}]
function mgs:v5.10.0/multiplayer/build_sidebar with storage mgs:temp sidebar

