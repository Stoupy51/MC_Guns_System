
#> mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar_point
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar {letter:"A"} [ as @e[type=minecraft:marker,tag=mgs.dom_label_A] ]
#			mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar {letter:"B"} [ as @e[type=minecraft:marker,tag=mgs.dom_label_B] ]
#			mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar {letter:"C"} [ as @e[type=minecraft:marker,tag=mgs.dom_label_C] ]
#			mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar {letter:"D"} [ as @e[type=minecraft:marker,tag=mgs.dom_label_D] ]
#			mgs:v5.10.0/multiplayer/gamemodes/dom/sidebar {letter:"E"} [ as @e[type=minecraft:marker,tag=mgs.dom_label_E] ]
#
# @args		letter (string)
#

$execute if score @s mgs.mp.zone_holder matches 0 run data modify storage mgs:temp sidebar.rows[-1][1] append value {text:"  $(letter)",color:"gray",bold:true}
$execute if score @s mgs.mp.zone_holder matches 1 run data modify storage mgs:temp sidebar.rows[-1][1] append value {text:"  $(letter)",color:"red",bold:true}
$execute if score @s mgs.mp.zone_holder matches 2 run data modify storage mgs:temp sidebar.rows[-1][1] append value {text:"  $(letter)",color:"blue",bold:true}
$execute if score @s mgs.mp.zone_holder matches 3 run data modify storage mgs:temp sidebar.rows[-1][1] append value {text:"  $(letter)",color:"yellow",bold:true}

