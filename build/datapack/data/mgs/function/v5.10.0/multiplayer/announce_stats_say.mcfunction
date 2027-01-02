
#> mgs:v5.10.0/multiplayer/announce_stats_say
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/announce_stats_one with storage mgs:temp _rank
#
# @args		place (unknown)
#			n0 (unknown)
#			n1 (unknown)
#			n2 (unknown)
#

$tellraw @a[scores={mgs.mp.in_game=1..}] ["",{text:"#*+",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"#$(place)",color:"gold"}]},{text:"#$(place)",color:"gold"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"$(n0)",color:"green"}]},{text:"$(n0)",color:"green"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"$(n1)",color:"red"}]},{text:"$(n1)",color:"red"},{text:"#&*-",font:"mgs:blanks"},{text:"",font:"mgs:backwards",extra:[{text:"+$(n2)",color:"gold"}]},{text:"+$(n2)",color:"gold"},"   ",["",{"text":"[","color":"dark_gray"},{"score":{"name":"@s","objective":"mgs.mp.xp_level"},"color":"gold"},{"text":"] ","color":"dark_gray"},{"selector":"@s"}]]

